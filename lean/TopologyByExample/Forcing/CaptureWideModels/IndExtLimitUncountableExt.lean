/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtLimitUncountableInd

/-!
# `ElemExtAt`, `HasIndExt`, and full `IndExtState.limit_uncountable_cof`

Completes the uncountable-cofinality (`cf(δ) > ω`) limit step on `IndExtState`
without requiring `hind_ext` as an external hypothesis (given a shared countable
forbidden set `V₀` for the proper stages `j ∈ N ∩ δ`):

1. `elemGeneric_pullback_completeEmbed`: pulling back an `N`-generic filter
   on `P` along a `CompleteEmbedding Q P` with `emb.fn, Q.P, Q.le, P.P, P.le ∈ N`
   and `HasCCC M Q` yields an `N`-generic filter on `Q`.
2. `apply_emb_empty_guide` and `on_padRight_iff`: evaluate `S.emb n k` on a
   base condition `ZFSet.pair a ∅` and characterize `On (zfNat (n + k))` on
   `concatTuple n k x y` after padding.
3. `elemExtAt_limit_uncountable_cof`: lifts `ElemExtAt` from a cut `j₀ ∈ N ∩ δ`
   bounding `dom q` to `δ` via `indGenAt_limit_uncountable_cof` and two
   applications of `elemUnique_of_towerRO` (at `j₀` for `q ∈ G_xy`, and at `δ`
   for `ExtendsElem S n k N G_x G_xy`).
4. `hasIndExt_limit_uncountable_cof` and
   `IndExtState.limit_uncountable_cof_full`: assemble the complete
   `IndExtState s c P_tag δ θ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta
open Tools (exists_elem_max_antichain_countable isElemGeneric_of_meets_countable_max_antichain
  HThetaFormula HThetaTerm elem_witness_of_HTheta)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Pulling back `N`-generic filters along a complete embedding -/

set_option linter.longDeclaration false in
/-- Pulling back an `N`-generic filter `G_P` on `P` along a complete embedding
`emb : CompleteEmbedding Q P` with parameters in `N ≺ H(θ)^M` (where `Q` is ccc)
yields an `N`-generic filter on `Q`. -/
theorem elemGeneric_pullback_completeEmbed {M : CTM.{u}}
    {Q P : ForcingPoset M.carrier} (emb : CompleteEmbedding Q P)
    (hccc : HasCCC M.carrier Q)
    {θ N : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hQN : Q.P ∈ N) (hQLN : Q.le ∈ N) (hQ1N : Q.one ∈ N)
    (hPN : P.P ∈ N) (hPLN : P.le ∈ N) (hembN : emb.fn ∈ N)
    {G_P : Set ZFSet.{u}} (hGP : IsElemGeneric P N G_P) :
    IsElemGeneric Q N { p | p ∈ Q.P ∧ p ∈ N ∧
      ∃ r ∈ G_P, P.Le r (apply emb.fn p) } := by
  let H : Set ZFSet.{u} :=
    { p | p ∈ Q.P ∧ p ∈ N ∧ ∃ r ∈ G_P, P.Le r (apply emb.fn p) }
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hHtr := heredCardLtIn_isTransitive hθM hθReg.1
  have hmeet_ant : ∀ A ∈ N, A ⊆ N → IsCountableIn M.carrier A → Q.IsMaxAntichain A →
      ∃ a ∈ H, a ∈ A := by
    intro A hAN hAsubN _ hAMax
    let D' := ZFSet.sep (fun r ↦ ∃ a ∈ A, ∃ y ∈ P.P,
      ZFSet.pair a y ∈ emb.fn ∧ P.Le r y) P.P
    have hD'M : D' ∈ M.carrier := by
      have _ : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
      have _ := P.P_mem; have _ := P.le_mem; have _ := emb.fn_mem
      have hle_d : Definable2 M.carrier P.Le := by
        change Definable2 M.carrier fun x y ↦ ZFSet.pair x y ∈ P.le; zfdef
      exact sep_mem_of_definable (by zfdef [hle_d]) P.P_mem
    have hD'H : D' ∈ heredCardLtIn M.carrier θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hD'M (hEl.1 hPN) ZFSet.sep_subset
    have hD'N : D' ∈ N := by
      have hfm := HThetaFormula.all (HThetaFormula.iff
        (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
        ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
          (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)).and
            (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)).and
              ((HThetaFormula.mem
                  (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
                  (HThetaTerm.var 6)).and
                (HThetaFormula.mem
                  (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0))
                  (HThetaTerm.var 7)))))))))
      have hiff_body : ∀ r ∈ heredCardLtIn M.carrier θ,
          envCons r (envCons D' (envOfList [P.P, A, emb.fn, P.le])) 0 ∈
              envCons r (envCons D' (envOfList [P.P, A, emb.fn, P.le])) 1 ↔
            envCons r (envCons D' (envOfList [P.P, A, emb.fn, P.le])) 0 ∈
                envCons r (envCons D' (envOfList [P.P, A, emb.fn, P.le])) 2 ∧
              ∃ a ∈ heredCardLtIn M.carrier θ,
                envCons a (envCons r (envCons D' (envOfList [P.P, A, emb.fn, P.le]))) 0 ∈
                    envCons a (envCons r (envCons D' (envOfList [P.P, A, emb.fn, P.le]))) 4 ∧
                  ∃ y ∈ heredCardLtIn M.carrier θ,
                    envCons y (envCons a (envCons r (envCons D'
                        (envOfList [P.P, A, emb.fn, P.le])))) 0 ∈
                      envCons y (envCons a (envCons r (envCons D'
                        (envOfList [P.P, A, emb.fn, P.le])))) 4 ∧
                    (envCons y (envCons a (envCons r (envCons D'
                        (envOfList [P.P, A, emb.fn, P.le])))) 1).pair
                      (envCons y (envCons a (envCons r (envCons D'
                        (envOfList [P.P, A, emb.fn, P.le])))) 0) ∈
                      envCons y (envCons a (envCons r (envCons D'
                        (envOfList [P.P, A, emb.fn, P.le])))) 6 ∧
                    (envCons y (envCons a (envCons r (envCons D'
                        (envOfList [P.P, A, emb.fn, P.le])))) 2).pair
                      (envCons y (envCons a (envCons r (envCons D'
                        (envOfList [P.P, A, emb.fn, P.le])))) 0) ∈
                      envCons y (envCons a (envCons r (envCons D'
                        (envOfList [P.P, A, emb.fn, P.le])))) 7 := fun r _ ↦ by
        dsimp only [envCons, envOfList]
        rw [ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ ⟨?_, fun ⟨a, _, ha, y, _, hy, h1, h2⟩ ↦
          ⟨a, ha, y, hy, h1, h2⟩⟩
        rintro ⟨a, ha, y, hy, h1, h2⟩
        exact ⟨a, hHtr _ (hEl.1 hAN) ha, ha, y, hHtr _ (hEl.1 hPN) hy, hy, h1, h2⟩
      obtain ⟨D'', hD''N, hD''R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
        (l := [P.P, A, emb.fn, P.le])
        (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl <;> assumption)
        ⟨P.P, hPN⟩ ⟨D', hD'H, hiff_body⟩
      have hEq : D' = D'' := ZFSet.ext fun r ↦ by
        by_cases hr : r ∈ heredCardLtIn M.carrier θ
        · have h1 := hiff_body r hr; have h2 := hD''R r hr
          dsimp only [envCons, envOfList] at h1 h2
          exact h1.trans h2.symm
        · exact ⟨fun h ↦ (hr (hHtr _ hD'H h)).elim,
            fun h ↦ (hr (hHtr _ (hEl.1 hD''N) h)).elim⟩
      exact hEq ▸ hD''N
    have hD'D : P.IsDense D' := fun r hr ↦ by
      obtain ⟨q, hqQ, hred⟩ := emb.reduction r hr
      obtain ⟨a, haA, w, hwQ, hwq, hwa⟩ := hAMax.2 q hqQ
      obtain ⟨z, hzP, hzw, hzr⟩ := hred w hwQ hwq
      have hya := emb.apply_mem_P (hAMax.1.1 haA)
      have hmem : ZFSet.pair a (apply emb.fn a) ∈ emb.fn :=
        pair_apply_mem (isFunction_of_isFunc emb.isFunc)
          ((dom_eq_of_isFunc emb.isFunc).symm ▸ hAMax.1.1 haA)
      have hza : P.Le z (apply emb.fn a) :=
        P.le_trans hzw (emb.mono w hwQ a (hAMax.1.1 haA) hwa)
      exact ⟨z, ZFSet.mem_sep.mpr ⟨hzP, a, haA, apply emb.fn a, hya, hmem, hza⟩, hzr⟩
    obtain ⟨r, hrG, hrD⟩ := hGP.meets_dense D' hD'N hD'D
    obtain ⟨_, a, haA, y, _, hay, hry⟩ := ZFSet.mem_sep.mp hrD
    have hye : y = apply emb.fn a :=
      (apply_eq_of_mem (isFunction_of_isFunc emb.isFunc) hay).symm
    exact ⟨a, ⟨hAMax.1.1 haA, hAsubN haA, r, hrG, hye ▸ hry⟩, haA⟩
  let res : Tools.IsElemGeneric Q N H :=
    isElemGeneric_of_meets_countable_max_antichain hccc hθM hθReg h1θ hEl hQN hQLN
      (fun p hp ↦ ⟨hp.1, hp.2.1⟩)
      ⟨Q.one_mem_P, hQ1N, P.one, hGP.one_mem, emb.map_one.symm ▸ P.le_refl _ P.one_mem_P⟩
      (fun {p q} hp hqQ hqN hle ↦ by
        obtain ⟨r, hrG, hrp⟩ := hp.2.2
        exact ⟨hqQ, hqN, r, hrG, P.le_trans hrp (emb.mono p hp.1 q hqQ hle)⟩)
      (fun {p q} hp hq ↦ by
        let E := ZFSet.sep (fun w ↦
          (Q.Le w p ∧ Q.Le w q) ∨ Q.Incompat w p ∨ Q.Incompat w q) Q.P
        have hEM : E ∈ M.carrier := by
          have hpM := TransitiveModel.trans Q.P_mem hp.1
          have hqM := TransitiveModel.trans Q.P_mem hq.1
          have _ := Q.P_mem; have _ := Q.le_mem
          have hleQ_d : Definable2 M.carrier Q.Le := by
            change Definable2 M.carrier fun x y ↦ ZFSet.pair x y ∈ Q.le; zfdef
          have hinc_d : Definable2 M.carrier Q.Incompat := by
            unfold ForcingPoset.Incompat ForcingPoset.Compat; zfdef [hleQ_d]
          exact sep_mem_of_definable (by zfdef [hleQ_d, hinc_d]) Q.P_mem
        have hEH : E ∈ heredCardLtIn M.carrier θ :=
          subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hEM (hEl.1 hQN) ZFSet.sep_subset
        have hEN : E ∈ N := by
          have hfm := HThetaFormula.all (HThetaFormula.iff
            (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
            ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
              (((HThetaFormula.mem
                  (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 4))
                  (HThetaTerm.var 3)).and
                (HThetaFormula.mem
                  (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 5))
                  (HThetaTerm.var 3))).or
                ((HThetaFormula.not (HThetaFormula.ex
                    ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3)).and
                      ((HThetaFormula.mem
                          (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1))
                          (HThetaTerm.var 4)).and
                        (HThetaFormula.mem
                          (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 5))
                          (HThetaTerm.var 4)))))).or
                  (HThetaFormula.not (HThetaFormula.ex
                    ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3)).and
                      ((HThetaFormula.mem
                          (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1))
                          (HThetaTerm.var 4)).and
                        (HThetaFormula.mem
                          (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 6))
                          (HThetaTerm.var 4))))))))))
          have hiff_body : ∀ w ∈ heredCardLtIn M.carrier θ,
              envCons w (envCons E (envOfList [Q.P, Q.le, p, q])) 0 ∈
                  envCons w (envCons E (envOfList [Q.P, Q.le, p, q])) 1 ↔
                envCons w (envCons E (envOfList [Q.P, Q.le, p, q])) 0 ∈
                    envCons w (envCons E (envOfList [Q.P, Q.le, p, q])) 2 ∧
                  (((envCons w (envCons E (envOfList [Q.P, Q.le, p, q])) 0).pair
                      (envCons w (envCons E (envOfList [Q.P, Q.le, p, q])) 4) ∈
                        envCons w (envCons E (envOfList [Q.P, Q.le, p, q])) 3 ∧
                    (envCons w (envCons E (envOfList [Q.P, Q.le, p, q])) 0).pair
                      (envCons w (envCons E (envOfList [Q.P, Q.le, p, q])) 5) ∈
                        envCons w (envCons E (envOfList [Q.P, Q.le, p, q])) 3) ∨
                   (¬ ∃ z ∈ heredCardLtIn M.carrier θ,
                      envCons z (envCons w (envCons E (envOfList [Q.P, Q.le, p, q]))) 0 ∈
                        envCons z (envCons w (envCons E (envOfList [Q.P, Q.le, p, q]))) 3 ∧
                      (envCons z (envCons w (envCons E (envOfList [Q.P, Q.le, p, q]))) 0).pair
                        (envCons z (envCons w (envCons E (envOfList [Q.P, Q.le, p, q]))) 1) ∈
                          envCons z (envCons w (envCons E (envOfList [Q.P, Q.le, p, q]))) 4 ∧
                      (envCons z (envCons w (envCons E (envOfList [Q.P, Q.le, p, q]))) 0).pair
                        (envCons z (envCons w (envCons E (envOfList [Q.P, Q.le, p, q]))) 5) ∈
                          envCons z (envCons w (envCons E (envOfList [Q.P, Q.le, p, q]))) 4) ∨
                   (¬ ∃ z ∈ heredCardLtIn M.carrier θ,
                      envCons z (envCons w (envCons E (envOfList [Q.P, Q.le, p, q]))) 0 ∈
                        envCons z (envCons w (envCons E (envOfList [Q.P, Q.le, p, q]))) 3 ∧
                      (envCons z (envCons w (envCons E (envOfList [Q.P, Q.le, p, q]))) 0).pair
                        (envCons z (envCons w (envCons E (envOfList [Q.P, Q.le, p, q]))) 1) ∈
                          envCons z (envCons w (envCons E (envOfList [Q.P, Q.le, p, q]))) 4 ∧
                      (envCons z (envCons w (envCons E (envOfList [Q.P, Q.le, p, q]))) 0).pair
                        (envCons z (envCons w (envCons E (envOfList [Q.P, Q.le, p, q]))) 6) ∈
                          envCons z (envCons w (envCons E (envOfList [Q.P, Q.le, p, q]))) 4)) :=
            fun w _ ↦ by
              dsimp only [envCons, envOfList]; rw [ZFSet.mem_sep]
              refine and_congr_right fun _ ↦ or_congr_right (or_congr ?_ ?_)
              · exact not_congr ⟨fun ⟨z, hz, h1, h2⟩ ↦ ⟨z, hHtr _ (hEl.1 hQN) hz, hz, h1, h2⟩,
                  fun ⟨z, _, hz, h1, h2⟩ ↦ ⟨z, hz, h1, h2⟩⟩
              · exact not_congr ⟨fun ⟨z, hz, h1, h2⟩ ↦ ⟨z, hHtr _ (hEl.1 hQN) hz, hz, h1, h2⟩,
                  fun ⟨z, _, hz, h1, h2⟩ ↦ ⟨z, hz, h1, h2⟩⟩
          obtain ⟨E', hE'N, hE'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
            (l := [Q.P, Q.le, p, q])
            (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                rcases hz with rfl | rfl | rfl | rfl
                · exact hQN
                · exact hQLN
                · exact hp.2.1
                · exact hq.2.1)
            ⟨Q.P, hQN⟩ ⟨E, hEH, hiff_body⟩
          have hEq : E = E' := ZFSet.ext fun w ↦ by
            by_cases hw : w ∈ heredCardLtIn M.carrier θ
            · have h1 := hiff_body w hw; have h2 := hE'R w hw
              dsimp only [envCons, envOfList] at h1 h2
              exact h1.trans h2.symm
            · exact ⟨fun h ↦ (hw (hHtr _ hEH h)).elim,
                fun h ↦ (hw (hHtr _ (hEl.1 hE'N) h)).elim⟩
          exact hEq ▸ hE'N
        have hED : Q.IsDense E := fun r hr ↦ by
          by_cases h1 : Q.Compat r p
          · obtain ⟨r₁, hr₁, h1r, h1p⟩ := h1
            by_cases h2 : Q.Compat r₁ q
            · obtain ⟨r₂, hr₂, h2r₁, h2q⟩ := h2
              exact ⟨r₂, ZFSet.mem_sep.mpr ⟨hr₂, .inl ⟨Q.le_trans h2r₁ h1p, h2q⟩⟩,
                Q.le_trans h2r₁ h1r⟩
            · exact ⟨r₁, ZFSet.mem_sep.mpr ⟨hr₁, .inr (.inr h2)⟩, h1r⟩
          · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr (.inl h1)⟩, Q.le_refl r hr⟩
        obtain ⟨A, hAN, hAE, hAsubN, hAcnt, hAMax⟩ :=
          exists_elem_max_antichain_countable hccc hθM hθReg h1θ hEl hQN hQLN hEN
            ZFSet.sep_subset hED
        obtain ⟨a, haH, haA⟩ := hmeet_ant A hAN hAsubN hAcnt hAMax
        obtain ⟨_, hcase⟩ := ZFSet.mem_sep.mp (hAE haA)
        rcases hcase with hboth | hinp | hinq
        · exact ⟨a, haH, hboth.1, hboth.2⟩
        · obtain ⟨ra, hraG, hrap⟩ := haH.2.2
          obtain ⟨rp, hrpG, hrpp⟩ := hp.2.2
          obtain ⟨r, hrG, h1, h2⟩ := hGP.directed hraG hrpG
          exact (emb.incompat a haH.1 p hp.1 hinp
            ⟨r, (hGP.subset r hrG).1, P.le_trans h1 hrap, P.le_trans h2 hrpp⟩).elim
        · obtain ⟨ra, hraG, hrap⟩ := haH.2.2
          obtain ⟨rq, hrqG, hrqq⟩ := hq.2.2
          obtain ⟨r, hrG, h1, h2⟩ := hGP.directed hraG hrqG
          exact (emb.incompat a haH.1 q hq.1 hinq
            ⟨r, (hGP.subset r hrG).1, P.le_trans h1 hrap, P.le_trans h2 hrqq⟩).elim)
      hmeet_ant
  exact ⟨res.subset, res.one_mem, res.upward, res.directed, res.meets_dense⟩

/-! ### 2. Base conditions under `S.emb` and `concatTuple` -/

private theorem pair_mem_elem {M : CTM.{u}} {θ N a b : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (haN : a ∈ N) (hbN : b ∈ N) :
    ZFSet.pair a b ∈ N := by
  have hfm := HThetaFormula.eq (HThetaTerm.var 0)
    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 2))
  obtain ⟨z, hzN, hze⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
    (l := [a, b]) (by intro w hw; rcases List.mem_cons.mp hw with rfl | hw
                      · exact haN
                      · exact (List.mem_singleton.mp hw) ▸ hbN)
    ⟨a, haN⟩ ⟨ZFSet.pair a b, pair_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 haN) (hEl.1 hbN), rfl⟩
  exact hze ▸ hzN

private theorem fst_mem_elem {M : CTM.{u}} {θ N a b : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hpN : ZFSet.pair a b ∈ N) :
    a ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have haH : a ∈ heredCardLtIn M.carrier θ :=
    hH _ (hH _ (hEl.1 hpN) (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  have hbH : b ∈ heredCardLtIn M.carrier θ :=
    hH _ (hH _ (hEl.1 hpN) (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  have hfm := HThetaFormula.ex (HThetaFormula.eq (HThetaTerm.var 2)
    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)))
  obtain ⟨a', ha'N, b', _, he⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
    (l := [ZFSet.pair a b]) (by intro w hw; exact (List.mem_singleton.mp hw) ▸ hpN)
    ⟨ZFSet.pair a b, hpN⟩ ⟨a, haH, b, hbH, rfl⟩
  obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
  exact ha'N

private theorem apply_mem_elem {M : CTM.{u}} {θ N f a B : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hff : IsFunction f) (hdom : a ∈ dom f)
    (hfN : f ∈ N) (haN : a ∈ N) (hBN : B ∈ N) (happ : apply f a ∈ B) :
    apply f a ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hfm := HThetaFormula.mem
    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)) (HThetaTerm.var 2)
  obtain ⟨y, hyN, hay⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
    (l := [a, f]) (by intro w hw; rcases List.mem_cons.mp hw with rfl | hw
                      · exact haN
                      · exact (List.mem_singleton.mp hw) ▸ hfN)
    ⟨B, hBN⟩ ⟨apply f a, hH _ (hEl.1 hBN) happ, pair_apply_mem hff hdom⟩
  exact (apply_eq_of_mem hff hay) ▸ hyN

/-- `S.emb n k` sends a base condition `ZFSet.pair a ∅` to
`ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) ∅`. -/
theorem apply_emb_empty_guide (S : RemapStageData s c P_tag δ) (n k : ℕ)
    {a : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) :
    apply (S.emb n k).fn (ZFSet.pair a ∅) =
      ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) ∅ := by
  cases k with
  | zero =>
    have hp : ZFSet.pair a ∅ ∈ (S.iters n).poset.P :=
      ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid δ)⟩
    rw [S.apply_emb_zero n hp]
    have hfn : (padRightEmbedLift s c n 0).fn = padZeroGraph c n 0 := rfl
    rw [hfn, apply_padZeroGraph c ha]
    have hf := c.forest.mem_power.mp ha
    have hf' : (zfNat (n + 0)).IsFunc c.J a := by simpa only [Nat.add_zero] using hf
    refine congrArg (fun b ↦ ZFSet.pair b ∅) ?_
    exact (CaptureTraces.func_ext (padRight_func c hf) hf' fun i hi ↦ by
      obtain ⟨j, rfl⟩ := index_cases hi
      change apply (zfFinSeq (n + 0) fun r : Fin (n + 0) ↦
        if r.val < n then apply a (zfNat r.val) else rndBinSeqs) (zfNat j.val) = _
      rw [tuple_apply, ite_eq_left (by have := j.isLt; omega)]).symm
  | succ k =>
    have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool δ := mem_pool.mpr (s.base.empty_valid δ)
    have hp : ZFSet.pair a ∅ ∈ (S.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩
    rw [S.apply_emb_succ n k hp]
    rw [apply_remapGraph P_tag S.kinds_mem (n + 1) (S.iters n) (S.iters (n + (k + 1)))
      (padRightEmbedLift s c n (k + 1)) ha h0_pool]
    have hrem : remapCondAt P_tag S.kinds (n + 1) ∅ = ∅ := by
      ext z; simp only [remapCondAt, ZFSet.notMem_empty, iff_false]
      intro hz
      obtain ⟨p, _⟩ := ZFSet.mem_range.mp hz
      exact ZFSet.notMem_empty p.val p.property
    rw [hrem]

/-- `On (zfNat (n + k)) (concatTuple n k x y)` on a right-padded base condition
agrees with `On (zfNat n) x`. -/
@[nolint unusedArguments]
theorem on_padRight_concatTuple_iff {W : Set ZFSet.{u}} [TransitiveModel W]
    {n k : ℕ} {x y a : ZFSet.{u}}
    (ha : a ∈ (extraZeroLift s c n).P) :
    On (zfNat (n + k)) (concatTuple n k x y) (apply (padRightEmbedLift s c n k).fn a) ↔
      On (zfNat n) x a := by
  have hfn : (padRightEmbedLift s c n k).fn = padZeroGraph c n k := rfl
  rw [hfn, apply_padZeroGraph c ha]
  constructor
  · intro h i hi
    obtain ⟨i', rfl⟩ := index_cases hi
    have h1 := h _ (index_mem ⟨i'.val, by omega⟩)
    have hcx : apply (concatTuple n k x y) (zfNat i'.val) = apply x (zfNat i'.val) := by
      dsimp only [concatTuple]
      rw [tuple_apply (f := fun r : Fin (n + k) ↦
        if r.val < n then apply x (zfNat r.val) else apply y (zfNat (r.val - n)))
        ⟨i'.val, by omega⟩, ite_eq_left i'.isLt]
    have hpa : apply (padRight n k a) (zfNat i'.val) = apply a (zfNat i'.val) := by
      dsimp only [padRight]
      rw [tuple_apply (f := fun r : Fin (n + k) ↦
        if r.val < n then apply a (zfNat r.val) else rndBinSeqs)
        ⟨i'.val, by omega⟩, ite_eq_left i'.isLt]
    rwa [hcx, hpa] at h1
  · intro h i hi
    obtain ⟨i', rfl⟩ := index_cases hi
    have hpa : apply (padRight n k a) (zfNat i'.val) =
        if i'.val < n then apply a (zfNat i'.val) else rndBinSeqs := by
      dsimp only [padRight]
      exact tuple_apply (f := fun r : Fin (n + k) ↦
        if r.val < n then apply a (zfNat r.val) else rndBinSeqs) i'
    rw [hpa]
    split_ifs with hlt
    · have hcx : apply (concatTuple n k x y) (zfNat i'.val) = apply x (zfNat i'.val) := by
        dsimp only [concatTuple]
        rw [tuple_apply (f := fun r : Fin (n + k) ↦
          if r.val < n then apply x (zfNat r.val) else apply y (zfNat (r.val - n)))
          i', ite_eq_left hlt]
      rw [hcx]; exact h _ (index_mem ⟨i'.val, hlt⟩)
    · exact fun _ hmem _ ↦ hmem

/-! ### 3. Restricting an `N`-generic from `δ` to a stage `j ∈ N ∩ δ` -/

/-- Restricting an `N`-generic filter `G` on `I.poset` to `(I.stage j hj).poset`
(for `j ∈ N ∩ δ`) preserves `IsElemGeneric`. -/
theorem restrict_elemGeneric_top {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ) (hccc : HasCCC M.carrier I.poset)
    {θ N j : ZFSet.{u}} (hj : j ∈ δ)
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hP₁N : (I.stage j hj).poset.P ∈ N) (hL₁N : (I.stage j hj).poset.le ∈ N)
    (hPN : I.poset.P ∈ N) (hLN : I.poset.le ∈ N)
    (hjN : j ∈ N)
    {G : Set ZFSet.{u}} (hG : IsElemGeneric I.poset N G) :
    IsElemGeneric (I.stage j hj).poset N { p | p ∈ G ∧ p ∈ (I.stage j hj).poset.P } := by
  let I₁ := I.stage j hj
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hsub : j ⊆ δ := I.ord.isTransitive j hj
  have hccc₁ : HasCCC M.carrier I₁.poset :=
    hasCCC_of_projection (I.hasProjection_cut I₁ hsub) hccc
  have hliftP : ∀ {p}, p ∈ I₁.poset.P → p ∈ I.poset.P := fun hp ↦ by
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hsub)⟩
  let res : Tools.IsElemGeneric I₁.poset N { p | p ∈ G ∧ p ∈ I₁.poset.P } :=
    isElemGeneric_of_meets_countable_max_antichain hccc₁ hθM hθReg h1θ hEl hP₁N hL₁N
      (fun p hp ↦ ⟨hp.2, (hG.subset p hp.1).2⟩)
      ⟨hG.one_mem, I₁.poset.one_mem_P⟩
      (fun hp hqP hqN hle ↦
        ⟨hG.upward hp.1 (hliftP hqP) hqN ((pair_stage_le_iff I hj hp.2 hqP).mp hle), hqP⟩)
      (by
        rintro p q ⟨hpG, hpP⟩ ⟨hqG, hqP⟩
        obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
        have hrP := (hG.subset r hrG).1
        have hrN := (hG.subset r hrG).2
        have hπ := I.hasProjection_cut I₁ hsub
        let rc := apply (PairIter.cutGraph I I₁) r
        have hrcP₁ : rc ∈ I₁.poset.P := apply_mem_codomain hπ.func hrP
        have hrcN : rc ∈ N := cut_mem_elem I hj hθM hθReg h1θ hEl hjN hrP hrN
        have hrcG : rc ∈ G := hG.upward hrG (hliftP hrcP₁) hrcN (by
          obtain ⟨ar, har, ur, hur, rfl⟩ := ZFSet.mem_prod.mp hrP
          simp only [rc, PairIter.apply_cutGraph I I₁ hsub har hur]
          exact pair_le_cut I hsub (TransitiveModel.trans I.mem hj) (I.ord.mem hj) har hur)
        refine ⟨rc, ⟨hrcG, hrcP₁⟩, ?_, ?_⟩
        · obtain ⟨ap, hap, up, hup, rfl⟩ := ZFSet.mem_prod.mp hpP
          have hcut_p : apply (PairIter.cutGraph I I₁) (ZFSet.pair ap up) = ZFSet.pair ap up := by
            rw [PairIter.apply_cutGraph I I₁ hsub hap (mem_pool.mpr ((mem_pool.mp hup).mono hsub))]
            congr 1; ext z; simp only [mem_restrict]
            exact ⟨And.left, fun hz ↦ by
              obtain ⟨l, _, y, _, rfl⟩ := ZFSet.mem_prod.mp ((mem_pool.mp hup).sub hz)
              exact ⟨hz, l, (mem_pool.mp hup).bound (mem_dom.mpr ⟨y, hz⟩), y, rfl⟩⟩
          exact hcut_p ▸ hπ.mono r hrP _ (hliftP hpP) hrp
        · obtain ⟨aq, haq, uq, huq, rfl⟩ := ZFSet.mem_prod.mp hqP
          have hcut_q : apply (PairIter.cutGraph I I₁) (ZFSet.pair aq uq) = ZFSet.pair aq uq := by
            rw [PairIter.apply_cutGraph I I₁ hsub haq (mem_pool.mpr ((mem_pool.mp huq).mono hsub))]
            congr 1; ext z; simp only [mem_restrict]
            exact ⟨And.left, fun hz ↦ by
              obtain ⟨l, _, y, _, rfl⟩ := ZFSet.mem_prod.mp ((mem_pool.mp huq).sub hz)
              exact ⟨hz, l, (mem_pool.mp huq).bound (mem_dom.mpr ⟨y, hz⟩), y, rfl⟩⟩
          exact hcut_q ▸ hπ.mono r hrP _ (hliftP hqP) hrq)
      (fun A hAN hAsubN _ hAMax ↦ by
        have hmax : I.poset.IsMaxAntichain A := pair_maxAntichain_lift I hj hAMax
        let D := ZFSet.sep (fun q ↦ ∃ a ∈ A, ZFSet.pair q a ∈ I.poset.le) I.poset.P
        have hDM : D ∈ M.carrier := by
          have _ : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
          have _ : I.poset.le ∈ M.carrier := I.poset.le_mem
          exact sep_mem_of_definable (by zfdef) I.poset.P_mem
        have hDH : D ∈ heredCardLtIn M.carrier θ :=
          subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM (hEl.1 hPN) ZFSet.sep_subset
        have hDN : D ∈ N := by
          have hfm := HThetaFormula.all (HThetaFormula.iff
            (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
            ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
              (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)).and
                (HThetaFormula.mem
                  (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
                  (HThetaTerm.var 5))))))
          have hiff_b : ∀ q ∈ heredCardLtIn M.carrier θ,
              envCons q (envCons D (envOfList [I.poset.P, A, I.poset.le])) 0 ∈
                  envCons q (envCons D (envOfList [I.poset.P, A, I.poset.le])) 1 ↔
                envCons q (envCons D (envOfList [I.poset.P, A, I.poset.le])) 0 ∈
                    envCons q (envCons D (envOfList [I.poset.P, A, I.poset.le])) 2 ∧
                  ∃ a ∈ heredCardLtIn M.carrier θ,
                    envCons a (envCons q (envCons D (envOfList [I.poset.P, A, I.poset.le]))) 0 ∈
                        envCons a (envCons q (envCons D (envOfList [I.poset.P, A, I.poset.le]))) 4 ∧
                      (envCons a (envCons q (envCons D
                          (envOfList [I.poset.P, A, I.poset.le]))) 1).pair
                        (envCons a (envCons q (envCons D
                          (envOfList [I.poset.P, A, I.poset.le]))) 0) ∈
                        envCons a (envCons q (envCons D
                          (envOfList [I.poset.P, A, I.poset.le]))) 5 := fun q _ ↦ by
            dsimp only [envCons, envOfList]; rw [ZFSet.mem_sep]
            exact and_congr_right fun _ ↦
              ⟨fun ⟨a, haA, hqa⟩ ↦ ⟨a, hH _ (hEl.1 hAN) haA, haA, hqa⟩,
               fun ⟨a, _, haA, hqa⟩ ↦ ⟨a, haA, hqa⟩⟩
          obtain ⟨D', hD'N, hD'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
            (l := [I.poset.P, A, I.poset.le])
            (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                rcases hz with rfl | rfl | rfl <;> assumption)
            ⟨I.poset.P, hPN⟩ ⟨D, hDH, hiff_b⟩
          have hEq : D = D' := ZFSet.ext fun q ↦ by
            by_cases hq : q ∈ heredCardLtIn M.carrier θ
            · have h1 := hiff_b q hq; have h2 := hD'R q hq
              dsimp only [envCons, envOfList] at h1 h2
              exact h1.trans h2.symm
            · exact ⟨fun h ↦ (hq (hH _ hDH h)).elim,
                fun h ↦ (hq (hH _ (hEl.1 hD'N) h)).elim⟩
          exact hEq ▸ hD'N
        have hDD : I.poset.IsDense D := fun p hp ↦ by
          obtain ⟨a, haA, w, hwP, hwp, hwa⟩ := hmax.2 p hp
          exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haA, hwa⟩, hwp⟩
        obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDN hDD
        obtain ⟨_, a, haA, hqa⟩ := ZFSet.mem_sep.mp hqD
        exact ⟨a, ⟨hG.upward hqG (hliftP (hAMax.1.1 haA)) (hAsubN haA) hqa,
          hAMax.1.1 haA⟩, haA⟩)
  exact ⟨res.subset, res.one_mem, res.upward, res.directed, res.meets_dense⟩

/-! ### 4. `elemExtAt_limit_uncountable_cof` and `hasIndExt_limit_uncountable_cof` -/

private theorem le_congr_ext {M : Set ZFSet.{u}} [TransitiveModel M]
    {P₁ P₂ : ForcingPoset M} (h : P₁ = P₂) {x y : ZFSet.{u}} :
    P₁.Le x y ↔ P₂.Le x y := by subst h; rfl

private theorem stage_le_0n_ext {S : RemapStageData s c P_tag δ} {m : ℕ} {x y : ZFSet.{u}} :
    (S.iters (0 + m)).poset.Le x y ↔ (S.iters m).poset.Le x y := by
  have aux : ∀ r (_ : r = 0 + m), (S.iters (0 + m)).poset.Le x y ↔ (S.iters r).poset.Le x y := by
    rintro _ rfl; exact Iff.rfl
  exact aux m (Nat.zero_add m).symm

private theorem stage_emb0_mem_P_ext {S : RemapStageData s c P_tag δ}
    {m : ℕ} {p : ZFSet.{u}} (hp : p ∈ (S.iters 0).poset.P) :
    apply (S.emb 0 m).fn p ∈ (S.iters m).poset.P := by
  have aux : ∀ r (_ : r = 0 + m), apply (S.emb 0 m).fn p ∈ (S.iters r).poset.P := by
    rintro _ rfl; exact (S.emb 0 m).apply_mem_P hp
  exact aux m (Nat.zero_add m).symm

private theorem restrict_extends_stage {S : RemapStageData s c P_tag δ}
    {j₀ : ZFSet.{u}} (hj₀ : j₀ ∈ δ) (Sj : RemapStageData s c P_tag j₀)
    (hk : restrict S.kinds j₀ = restrict Sj.kinds j₀)
    (hr : ∀ m, restrict (S.books m) j₀ = restrict (Sj.books m) j₀)
    {N : ZFSet.{u}} (hθM : θ ∈ s.middle.carrier) (hθReg : IsRegularCardinalIn s.middle.carrier θ)
    (h1θ : aleph1In s.middle.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn s.middle.carrier θ) N) (hj₀N : j₀ ∈ N)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {m : ℕ} {G : Set ZFSet.{u}}
    (hG_el : IsElemGeneric (S.iters m).poset N G)
    (hG_ext : ExtendsElem S 0 m N G₀ G) :
    ExtendsElem Sj 0 m N ((S.iters 0).projFilter ((S.iters 0).stage j₀ hj₀) G₀)
      { p | p ∈ G ∧ p ∈ ((S.iters m).stage j₀ hj₀).poset.P } := by
  have hpeq_0 := pair_stage_poset_eq_of_res (S.iters 0) (Sj.iters 0) hj₀ (hr 0)
  have hpeq_m := pair_stage_poset_eq_of_res (S.iters m) (Sj.iters m) hj₀ (hr m)
  have hsub := (S.iters m).ord.isTransitive j₀ hj₀
  have hsub0 := (S.iters 0).ord.isTransitive j₀ hj₀
  have hle_j : ∀ {a b}, a ∈ ((S.iters m).stage j₀ hj₀).poset.P →
      b ∈ ((S.iters m).stage j₀ hj₀).poset.P →
      ((Sj.iters m).poset.Le a b ↔ (S.iters m).poset.Le a b) := fun {a b} ha hb ↦
    (le_congr_ext hpeq_m.symm).trans (pair_stage_le_iff (S.iters m) hj₀ ha hb)
  intro p hpP hpN
  have hpS : p ∈ ((S.iters 0).stage j₀ hj₀).poset.P := hpeq_0.symm ▸ hpP
  have hpFull : p ∈ (S.iters 0).poset.P := by
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpS
    exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hsub0)⟩
  have hemb_eq : apply (Sj.emb 0 m).fn p = apply (S.emb 0 m).fn p :=
    (apply_emb_stage_eq (S := S) (Sj := Sj) hj₀ hk hr 0 m hpS).symm
  have hamp_j : apply (S.emb 0 m).fn p ∈ ((S.iters m).stage j₀ hj₀).poset.P :=
    hemb_eq ▸ (hpeq_m.symm ▸ stage_emb0_mem_P_ext hpP)
  have hamp_full : apply (S.emb 0 m).fn p ∈ (S.iters m).poset.P := by
    obtain ⟨a, ha, u, hu, he⟩ := ZFSet.mem_prod.mp hamp_j
    exact he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hsub)⟩
  rw [pair_projFilter_mem_iff (S.iters 0) hG₀ hj₀ hpS]
  refine (hG_ext p hpFull hpN).trans ⟨?_, ?_⟩
  · rintro ⟨r, hrG, hrl⟩
    have hrFull : r ∈ (S.iters m).poset.P := (hG_el.subset r hrG).1
    have hπ := (S.iters m).hasProjection_cut ((S.iters m).stage j₀ hj₀) hsub
    let rc := apply (PairIter.cutGraph (S.iters m) ((S.iters m).stage j₀ hj₀)) r
    have hrcP : rc ∈ ((S.iters m).stage j₀ hj₀).poset.P := apply_mem_codomain hπ.func hrFull
    have hrcN : rc ∈ N := cut_mem_elem (S.iters m) hj₀ hθM hθReg h1θ hEl hj₀N
      hrFull (hG_el.subset r hrG).2
    have hrc_G : rc ∈ G := hG_el.upward hrG (by
        obtain ⟨a, ha, u, hu, he⟩ := ZFSet.mem_prod.mp hrcP
        exact he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hsub)⟩) hrcN (by
      obtain ⟨ar, har, ur, hur, hre⟩ := ZFSet.mem_prod.mp hrFull
      simp only [rc, hre, PairIter.apply_cutGraph _ _ hsub har hur]
      exact pair_le_cut (S.iters m) hsub (TransitiveModel.trans (S.iters m).mem hj₀)
        ((S.iters m).ord.mem hj₀) har hur)
    have hamp_fix : apply (PairIter.cutGraph (S.iters m) ((S.iters m).stage j₀ hj₀))
        (apply (S.emb 0 m).fn p) = apply (S.emb 0 m).fn p := by
      obtain ⟨a, ha, u, hu, he⟩ := ZFSet.mem_prod.mp hamp_j
      rw [he, PairIter.apply_cutGraph _ _ hsub ha (mem_pool.mpr ((mem_pool.mp hu).mono hsub))]
      congr 1; ext z; simp only [mem_restrict]
      exact ⟨And.left, fun hz ↦ by
        obtain ⟨l, _, y', _, rfl⟩ := ZFSet.mem_prod.mp ((mem_pool.mp hu).sub hz)
        exact ⟨hz, l, (mem_pool.mp hu).bound (mem_dom.mpr ⟨y', hz⟩), y', rfl⟩⟩
    have hrc_le : (Sj.iters (0 + m)).poset.Le rc (apply (Sj.emb 0 m).fn p) := by
      rw [hemb_eq]
      have hmono := hπ.mono r hrFull _ hamp_full ((stage_le_0n_ext (S := S)).mp hrl)
      rw [hamp_fix] at hmono
      exact (stage_le_0n_ext (S := Sj)).mpr ((le_congr_ext hpeq_m).mp hmono)
    exact ⟨rc, ⟨hrc_G, hrcP⟩, hrc_le⟩
  · rintro ⟨r, ⟨hrG, hrP⟩, hrl⟩
    rw [hemb_eq] at hrl
    exact ⟨r, hrG, (stage_le_0n_ext (S := S)).mpr
      ((hle_j hrP hamp_j).mp ((stage_le_0n_ext (S := Sj)).mp hrl))⟩

set_option linter.longDeclaration false in
/-- `ElemExtAt` at an uncountable-cofinality limit cut `δ`, lifted from a cut
`j₀ ∈ N ∩ δ` bounding `dom q` via `indGenAt_limit_uncountable_cof` and
`elemUnique_of_towerRO` (at `j₀` for `q ∈ G_xy`, and at `δ` for
`ExtendsElem S n k N G_x G_xy`). -/
theorem elemExtAt_limit_uncountable_cof (S : RemapStageData s c P_tag δ)
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (stj : ∀ j, ∀ _hj : j ∈ δ, IndExtState s c P_tag j θ)
    (hkinds : ∀ j, ∀ hj : j ∈ δ, restrict S.kinds j = restrict (stj j hj).stage.kinds j)
    (hres : ∀ j, ∀ hj : j ∈ δ, ∀ m, restrict (S.books m) j = restrict ((stj j hj).stage.books m) j)
    (hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (h0_mem_δ : (∅ : ZFSet.{u}) ∈ δ)
    (hpow_P0 : powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hEmbN : ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ n, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 n).fn p ∈ gm.middleSubmodel)
    (hmp_prev : ∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
      ModelParams (stj j hj).stage (stj j hj).params gm ∧
      (∀ n, ((stj j hj).stage.emb 0 n).fn ∈ gm.middleSubmodel) ∧
      (∀ n, ∀ p ∈ ((stj j hj).stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
        apply ((stj j hj).stage.emb 0 n).fn p ∈ gm.middleSubmodel))
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {V₀ : ZFSet.{u}}
    (hV₀_ind : ∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
      IndGenAt (stj j hj).stage gm
        ((S.iters 0).projFilter ((S.iters 0).stage j hj) G₀)
        (isGeneric_congr_poset
          (pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj (hres j hj 0))
          ((S.iters 0).projFilter_generic _
            ((S.iters 0).ord.isTransitive j hj) hG₀)) V₀)
    (hV₀_ext : ∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
      ElemExtAt (stj j hj).stage gm
        ((S.iters 0).projFilter ((S.iters 0).stage j hj) G₀)
        (isGeneric_congr_poset
          (pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj (hres j hj 0))
          ((S.iters 0).projFilter_generic _
            ((S.iters 0).ord.isTransitive j hj) hG₀)) V₀) :
    ElemExtAt S gm G₀ hG₀ V₀ := by
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hδN : δ ∈ N := gm.M₀_subset_middleSubmodel (by
    have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix.aleph1]; exact h1θ) mp.delta_mem
  have h0N : (∅ : ZFSet.{u}) ∈ N := empty_mem_N' mp
  have hR_δ : TowerRO S :=
    towerRO_limit_uncountable_cof S (fun j hj ↦ (stj j hj).stage)
      (fun j hj ↦ (stj j hj).towerRO) hkinds hres hcof
  have hind_δ : IndGenAt S gm G₀ hG₀ V₀ :=
    indGenAt_limit_uncountable_cof S mp stj hkinds hres hcof h0_mem_δ hpow_P0 hmp_prev hG₀ hV₀_ind
  intro n k q hqP hqN x hx hxd hxN hxV G_x hGx_m hGx_el hGx_mb hGx_ext hcomp E₀ hE₀M hE₀X hE₀c
  -- Step 1: bound `q` below some cut `j₀ ∈ N ∩ δ`.
  obtain ⟨j₀, hj₀, hj₀N, hqPj₀⟩ :=
    elem_bound_of_mem_P (S.iters (n + k)) hcof hθM hθReg h1θ hEl hδN hqP hqN
  obtain ⟨mp_j, hEmb0_j, hemb_app_j⟩ := hmp_prev j₀ hj₀ hj₀N
  have hpeq_0 := pair_stage_poset_eq_of_res (S.iters 0) ((stj j₀ hj₀).stage.iters 0) hj₀
    (hres j₀ hj₀ 0)
  have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) ((stj j₀ hj₀).stage.iters n) hj₀
    (hres j₀ hj₀ n)
  have hpeq_nk := pair_stage_poset_eq_of_res (S.iters (n + k))
    ((stj j₀ hj₀).stage.iters (n + k)) hj₀ (hres j₀ hj₀ (n + k))
  let G₀j := (S.iters 0).projFilter ((S.iters 0).stage j₀ hj₀) G₀
  have hG₀j : IsGeneric ((stj j₀ hj₀).stage.iters 0).poset G₀j :=
    isGeneric_congr_poset hpeq_0
      ((S.iters 0).projFilter_generic _ ((S.iters 0).ord.isTransitive j₀ hj₀) hG₀)
  have hpow_j : powersetIn s.middle.carrier ((stj j₀ hj₀).stage.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ := by
    refine subset_mem_heredCardLtIn_of_mem hθM hθReg.1
      (powersetIn_mem ((stj j₀ hj₀).stage.iters 0).poset.P_mem) hpow_P0 fun z hz ↦ ?_
    obtain ⟨hzm, hzs⟩ := (mem_powersetIn ((stj j₀ hj₀).stage.iters 0).poset.P_mem).mp hz
    refine (mem_powersetIn (S.iters 0).poset.P_mem).mpr ⟨hzm, fun p hp ↦ ?_⟩
    have hpS : p ∈ ((S.iters 0).stage j₀ hj₀).poset.P := hpeq_0.symm ▸ hzs hp
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpS
    exact ZFSet.pair_mem_prod.mpr
      ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono ((S.iters 0).ord.isTransitive j₀ hj₀))⟩
  -- Step 2: restrict `G_x` to `j₀`, identify it with `hV₀_ind j₀`'s witness via uniqueness.
  have hGxj_res := restrict_elemGeneric_top (S.iters n) (S.cccs n) hj₀
    hθM hθReg h1θ hEl
    (hpeq_n ▸ mp_j.iterP_mem n) (hpeq_n ▸ mp_j.iterLe_mem n)
    (mp.iterP_mem n) (mp.iterLe_mem n) hj₀N hGx_el
  let Gxj : Set ZFSet.{u} := { p | p ∈ G_x ∧ p ∈ ((S.iters n).stage j₀ hj₀).poset.P }
  have hGxj_el : IsElemGeneric ((stj j₀ hj₀).stage.iters n).poset N Gxj := by
    have h1 := hGxj_res
    exact hpeq_n ▸ h1
  have hGxj_mb : MatchesBase (stj j₀ hj₀).stage n N x Gxj := fun a ha haN ↦ by
    have hp0 : ZFSet.pair a ∅ ∈ ((S.iters n).stage j₀ hj₀).poset.P :=
      ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid j₀)⟩
    exact (and_iff_left hp0).trans (hGx_mb a ha haN)
  have hGxj_ext : ExtendsElem (stj j₀ hj₀).stage 0 n N G₀j Gxj :=
    restrict_extends_stage hj₀ (stj j₀ hj₀).stage (hkinds j₀ hj₀) (hres j₀ hj₀)
      hθM hθReg h1θ hEl hj₀N hG₀ hGx_el hGx_ext
  obtain ⟨Gxj', hGxj'_m, hGxj'_el, hGxj'_mb, hGxj'_ext⟩ :=
    hV₀_ind j₀ hj₀ hj₀N n x hx hxd hxN hxV
  have hGxj'_ext' : ExtendsElem (stj j₀ hj₀).stage 0 n N G₀j Gxj' :=
    fun p hpP hpN ↦ (hGxj'_ext p hpP hpN).trans
      (exists_congr fun q ↦ and_congr_right fun _ ↦
        (stage_le_0n_ext (S := (stj j₀ hj₀).stage)).symm)
  have hGxj_eq : Gxj = Gxj' :=
    elemUnique_of_towerRO mp_j (stj j₀ hj₀).towerRO hpow_j hEmb0_j hemb_app_j hG₀j
      hx hxd hxN hGxj_el hGxj'_el hGxj_mb hGxj'_mb hGxj_ext hGxj'_ext'
  -- Step 3: apply `ElemExtAt` at stage `j₀` to get `y` and `G_{xy, j₀}` containing `q`.
  have hcomp_j : ∀ r ∈ Gxj, ((stj j₀ hj₀).stage.iters (n + k)).poset.Compat
      (apply ((stj j₀ hj₀).stage.emb n k).fn r) q := by
    intro r ⟨hrG, hrP⟩
    have hemb_rk : apply ((stj j₀ hj₀).stage.emb n k).fn r = apply (S.emb n k).fn r :=
      (apply_emb_stage_eq (S := S) (Sj := (stj j₀ hj₀).stage) hj₀ (hkinds j₀ hj₀) (hres j₀ hj₀)
        n k hrP).symm
    rw [hemb_rk]
    have h1 : apply (S.emb n k).fn r ∈ ((S.iters (n + k)).stage j₀ hj₀).poset.P := by
      rw [← hemb_rk]
      exact hpeq_nk.symm ▸ ((stj j₀ hj₀).stage.emb n k).apply_mem_P (hpeq_n ▸ hrP)
    exact hpeq_nk ▸ pair_stage_compat_of_compat (S.iters (n + k)) hj₀ h1 hqPj₀ (hcomp r hrG)
  have hqP_stj : q ∈ ((stj j₀ hj₀).stage.iters (n + k)).poset.P := hpeq_nk ▸ hqPj₀
  obtain ⟨y, hy, hyd, hyE, hyN, hyV, hdisj, Gxyj, _, hGxyj_el, hGxyj_mb, hGxyj_ext, hqGxyj, _⟩ :=
    hV₀_ext j₀ hj₀ hj₀N n k q hqP_stj hqN x hx hxd hxN hxV Gxj (hGxj_eq ▸ hGxj'_m)
      hGxj_el hGxj_mb hGxj_ext hcomp_j E₀ hE₀M hE₀X hE₀c
  -- Step 4: apply `indGenAt_limit_uncountable_cof` to `concatTuple n k x y`.
  have hxy_mem : concatTuple n k x y ∈ tuples s.middle.carrier c.X (zfNat (n + k)) := by
    let f : Fin (n + k) → ZFSet.{u} := fun r ↦
      if r.val < n then apply x (zfNat r.val) else apply y (zfNat (r.val - n))
    have hfX : ∀ r, f r ∈ c.X := fun r ↦ by
      dsimp only [f]; split_ifs with hlt
      · exact apply_mem_codomain ((mem_tuples (s.ground_sub c.mem_X)
          (zfNat_mem_omega n)).mp hx) (index_mem (⟨r.val, hlt⟩ : Fin n))
      · exact apply_mem_codomain ((mem_tuples (s.ground_sub c.mem_X)
          (zfNat_mem_omega k)).mp hy) (index_mem (⟨r.val - n, by omega⟩ : Fin k))
    have hcF : ZFSet.IsFunc (zfNat (n + k)) c.X (zfFinSeq (n + k) f) :=
      ⟨fun z hz ↦ by
        obtain ⟨i, rfl⟩ := mem_zfFinSeq_iff.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨index_mem i, hfX i⟩,
       fun i hi ↦ by
        obtain ⟨j, rfl⟩ := index_cases hi
        refine ⟨f j, mem_zfFinSeq_iff.mpr ⟨j, rfl⟩, fun w hw ↦ ?_⟩
        obtain ⟨j', he⟩ := mem_zfFinSeq_iff.mp hw
        obtain ⟨hje, rfl⟩ := ZFSet.pair_inj.mp he
        have : j' = j := Fin.ext (zfNat_injective hje.symm); rw [this]⟩
    exact (mem_tuples (s.ground_sub c.mem_X) (zfNat_mem_omega (n + k))).mpr hcF
  have hxy_d : Distinct (zfNat (n + k)) (concatTuple n k x y) := by
    intro i hi j hj hij
    obtain ⟨i', rfl⟩ := index_cases hi
    obtain ⟨j', rfl⟩ := index_cases hj
    have hci : apply (concatTuple n k x y) (zfNat i'.val) =
        if i'.val < n then apply x (zfNat i'.val) else apply y (zfNat (i'.val - n)) :=
      tuple_apply (f := fun r : Fin (n + k) ↦
        if r.val < n then apply x (zfNat r.val) else apply y (zfNat (r.val - n))) i'
    have hcj : apply (concatTuple n k x y) (zfNat j'.val) =
        if j'.val < n then apply x (zfNat j'.val) else apply y (zfNat (j'.val - n)) :=
      tuple_apply (f := fun r : Fin (n + k) ↦
        if r.val < n then apply x (zfNat r.val) else apply y (zfNat (r.val - n))) j'
    rw [hci, hcj] at hij
    by_cases h1 : i'.val < n <;> by_cases h2 : j'.val < n
    · rw [ite_eq_left h1, ite_eq_left h2] at hij
      exact hxd _ (index_mem (⟨i'.val, h1⟩ : Fin n)) _ (index_mem (⟨j'.val, h2⟩ : Fin n)) hij
    · rw [ite_eq_left h1, ite_eq_right h2] at hij
      exact (hdisj _ (index_mem (⟨i'.val, h1⟩ : Fin n)) _
        (index_mem (⟨j'.val - n, by omega⟩ : Fin k)) hij).elim
    · rw [ite_eq_right h1, ite_eq_left h2] at hij
      exact (hdisj _ (index_mem (⟨j'.val, h2⟩ : Fin n)) _
        (index_mem (⟨i'.val - n, by omega⟩ : Fin k)) hij.symm).elim
    · rw [ite_eq_right h1, ite_eq_right h2] at hij
      have heq := hyd _ (index_mem (⟨i'.val - n, by omega⟩ : Fin k)) _
        (index_mem (⟨j'.val - n, by omega⟩ : Fin k)) hij
      exact congrArg zfNat (by have := zfNat_injective heq; dsimp only at this; omega)
  have hxy_N : CaptureVertices.Avoids (zfNat (n + k)) (concatTuple n k x y) N := by
    intro i hi; obtain ⟨i', rfl⟩ := index_cases hi
    have hci : apply (concatTuple n k x y) (zfNat i'.val) =
        if i'.val < n then apply x (zfNat i'.val) else apply y (zfNat (i'.val - n)) :=
      tuple_apply (f := fun r : Fin (n + k) ↦
        if r.val < n then apply x (zfNat r.val) else apply y (zfNat (r.val - n))) i'
    rw [hci]; split_ifs with hlt
    · exact hxN _ (index_mem (⟨i'.val, hlt⟩ : Fin n))
    · exact hyN _ (index_mem (⟨i'.val - n, by omega⟩ : Fin k))
  have hxy_V : CaptureVertices.Avoids (zfNat (n + k)) (concatTuple n k x y) V₀ := by
    intro i hi; obtain ⟨i', rfl⟩ := index_cases hi
    have hci : apply (concatTuple n k x y) (zfNat i'.val) =
        if i'.val < n then apply x (zfNat i'.val) else apply y (zfNat (i'.val - n)) :=
      tuple_apply (f := fun r : Fin (n + k) ↦
        if r.val < n then apply x (zfNat r.val) else apply y (zfNat (r.val - n))) i'
    rw [hci]; split_ifs with hlt
    · exact hxV _ (index_mem (⟨i'.val, hlt⟩ : Fin n))
    · exact hyV _ (index_mem (⟨i'.val - n, by omega⟩ : Fin k))
  obtain ⟨G_xy, hGxy_m, hGxy_el, hGxy_mb, hGxy_ext⟩ :=
    hind_δ (n + k) (concatTuple n k x y) hxy_mem hxy_d hxy_N hxy_V
  have hGxy_ext' : ExtendsElem S 0 (n + k) N G₀ G_xy :=
    fun p hpP hpN ↦ (hGxy_ext p hpP hpN).trans
      (exists_congr fun q ↦ and_congr_right fun _ ↦ (stage_le_0n_ext (S := S)).symm)
  -- Step 5: `q ∈ G_xy` by uniqueness at `j₀`.
  have hqGxy : q ∈ G_xy := by
    have hres_xy := restrict_elemGeneric_top (S.iters (n + k)) (S.cccs (n + k)) hj₀
      hθM hθReg h1θ hEl
      (hpeq_nk ▸ mp_j.iterP_mem (n + k)) (hpeq_nk ▸ mp_j.iterLe_mem (n + k))
      (mp.iterP_mem (n + k)) (mp.iterLe_mem (n + k)) hj₀N hGxy_el
    let Gxyj' : Set ZFSet.{u} := { p | p ∈ G_xy ∧ p ∈ ((S.iters (n + k)).stage j₀ hj₀).poset.P }
    have hGxyj'_el : IsElemGeneric ((stj j₀ hj₀).stage.iters (n + k)).poset N Gxyj' :=
      hpeq_nk ▸ hres_xy
    have hGxyj'_mb : MatchesBase (stj j₀ hj₀).stage (n + k) N (concatTuple n k x y) Gxyj' :=
      fun a ha haN ↦ (and_iff_left (ZFSet.pair_mem_prod.mpr
        ⟨ha, mem_pool.mpr (s.base.empty_valid j₀)⟩)).trans (hGxy_mb a ha haN)
    have hGxyj'_ext : ExtendsElem (stj j₀ hj₀).stage 0 (n + k) N G₀j Gxyj' :=
      restrict_extends_stage hj₀ (stj j₀ hj₀).stage (hkinds j₀ hj₀) (hres j₀ hj₀)
        hθM hθReg h1θ hEl hj₀N hG₀ hGxy_el hGxy_ext'
    have hEq := elemUnique_of_towerRO mp_j (stj j₀ hj₀).towerRO hpow_j hEmb0_j hemb_app_j hG₀j
      hxy_mem hxy_d hxy_N hGxyj'_el hGxyj_el hGxyj'_mb hGxyj_mb hGxyj'_ext hGxyj_ext
    have hq_in : q ∈ Gxyj' := hEq ▸ hqGxyj
    exact hq_in.1
  -- Step 6: `ExtendsElem S n k N G_x G_xy` by pullback + `elemUnique_of_towerRO` at `δ`.
  have hext_nk : ExtendsElem S n k N G_x G_xy := by
    let H : Set ZFSet.{u} :=
      { p | p ∈ (S.iters n).poset.P ∧ p ∈ N ∧
        ∃ r ∈ G_xy, (S.iters (n + k)).poset.Le r (apply (S.emb n k).fn p) }
    have hH_el : IsElemGeneric (S.iters n).poset N H :=
      elemGeneric_pullback_completeEmbed (S.emb n k) (S.cccs n) hθM hθReg h1θ hEl
        (mp.iterP_mem n) (mp.iterLe_mem n) (iter_one_mem_elem mp n)
        (mp.iterP_mem (n + k)) (mp.iterLe_mem (n + k)) (hEmbN n k) hGxy_el
    have hH_mb : MatchesBase S n N x H := fun a ha haN ↦ by
      have hp0 : ZFSet.pair a ∅ ∈ (S.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid δ)⟩
      have hp0N : ZFSet.pair a ∅ ∈ N := pair_mem_elem hθM hθReg hωθ hEl haN h0N
      have ha'P : apply (padRightEmbedLift s c n k).fn a ∈ (extraZeroLift s c (n + k)).P :=
        (padRightEmbedLift s c n k).apply_mem_P ha
      have hpair_eq := apply_emb_empty_guide S n k ha
      have hpairN : ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) ∅ ∈ N := by
        rw [← hpair_eq]
        exact apply_mem_elem hθM hθReg hωθ hEl (isFunction_of_isFunc (S.emb n k).isFunc)
          ((dom_eq_of_isFunc (S.emb n k).isFunc).symm ▸ hp0)
          (hEmbN n k) hp0N (mp.iterP_mem (n + k)) ((S.emb n k).apply_mem_P hp0)
      have ha'N : apply (padRightEmbedLift s c n k).fn a ∈ N :=
        fst_mem_elem hθM hθReg hωθ hEl hpairN
      have hiff_xy : ZFSet.pair a ∅ ∈ H ↔
          ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) ∅ ∈ G_xy := by
        change (ZFSet.pair a ∅ ∈ (S.iters n).poset.P ∧ ZFSet.pair a ∅ ∈ N ∧
          ∃ r ∈ G_xy, (S.iters (n + k)).poset.Le r (apply (S.emb n k).fn (ZFSet.pair a ∅))) ↔ _
        rw [hpair_eq]
        refine (and_iff_right hp0).trans ((and_iff_right hp0N).trans ⟨?_, fun hg ↦
          ⟨_, hg, (S.iters (n + k)).poset.le_refl _ (hGxy_el.subset _ hg).1⟩⟩)
        rintro ⟨r, hrG, hrl⟩
        exact hGxy_el.upward hrG (ZFSet.pair_mem_prod.mpr
          ⟨ha'P, mem_pool.mpr (s.base.empty_valid δ)⟩) hpairN hrl
      exact hiff_xy.trans ((hGxy_mb _ ha'P ha'N).trans
        (on_padRight_concatTuple_iff (W := s.middle.carrier) ha))
    have hH_ext : ExtendsElem S 0 n N G₀ H := by
      intro p hpP hpN
      have hcomm : apply (S.emb 0 (n + k)).fn p =
          apply (S.emb n k).fn (apply (S.emb 0 n).fn p) := by
        have h := S.emb_comm 0 n k hpP
        have aux : ∀ m (hm : m = 0 + n),
            apply (S.emb 0 (n + k)).fn p =
              apply (S.emb m k).fn (apply (S.emb 0 n).fn p) := by
          rintro _ rfl; exact h
        exact aux n (Nat.zero_add n).symm
      have hamp_P : apply (S.emb 0 n).fn p ∈ (S.iters n).poset.P := stage_emb0_mem_P_ext hpP
      have hamp_N : apply (S.emb 0 n).fn p ∈ N := hemb_appN n p hpP hpN
      refine (hGxy_ext p hpP hpN).trans ⟨?_, ?_⟩
      · rintro ⟨r, hrG, hrl⟩
        rw [hcomm] at hrl
        exact ⟨apply (S.emb 0 n).fn p,
          ⟨hamp_P, hamp_N, r, hrG, hrl⟩,
          (stage_le_0n_ext (S := S)).mpr ((S.iters n).poset.le_refl _ hamp_P)⟩
      · rintro ⟨w, ⟨hwP, _, r, hrG, hrl⟩, hwp⟩
        refine ⟨r, hrG, (S.iters (n + k)).poset.le_trans hrl ?_⟩
        rw [hcomm]
        exact (S.emb n k).mono w hwP _ hamp_P ((stage_le_0n_ext (S := S)).mp hwp)
    have hEq := elemUnique_of_towerRO mp hR_δ hpow_P0 (hEmbN 0) hemb_appN hG₀
      hx hxd hxN hGx_el hH_el hGx_mb hH_mb hGx_ext hH_ext
    intro p hpP hpN
    have : p ∈ G_x ↔ p ∈ H := by rw [hEq]
    exact this.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hpP, hpN, h⟩⟩
  exact ⟨y, hy, hyd, hyE, hyN, hyV, hdisj,
    G_xy, hGxy_m, hGxy_el, hGxy_mb, hGxy_ext', hqGxy, hext_nk⟩

/-- Combined `HasIndExt` at an uncountable-cofinality limit cut `δ` when the
proper stages share a countable forbidden set `V₀` for each `(gm, G₀)`. -/
theorem hasIndExt_limit_uncountable_cof (S : RemapStageData s c P_tag δ)
    (params : ZFSet.{u})
    (stj : ∀ j, ∀ _hj : j ∈ δ, IndExtState s c P_tag j θ)
    (hkinds : ∀ j, ∀ hj : j ∈ δ, restrict S.kinds j = restrict (stj j hj).stage.kinds j)
    (hres : ∀ j, ∀ hj : j ∈ δ, ∀ m, restrict (S.books m) j = restrict ((stj j hj).stage.books m) j)
    (hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (h0_mem_δ : (∅ : ZFSet.{u}) ∈ δ)
    (hpow_P0 : powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hEmbN : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
      ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
      ∀ n, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
        apply (S.emb 0 n).fn p ∈ gm.middleSubmodel)
    (hmp_prev : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
      ∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
        ModelParams (stj j hj).stage (stj j hj).params gm ∧
        (∀ n, ((stj j hj).stage.emb 0 n).fn ∈ gm.middleSubmodel) ∧
        (∀ n, ∀ p ∈ ((stj j hj).stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
          apply ((stj j hj).stage.emb 0 n).fn p ∈ gm.middleSubmodel))
    (hshared : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
      ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
        ∃ V₀ ∈ s.middle.carrier, V₀ ⊆ c.X ∧ IsCountableIn s.middle.carrier V₀ ∧
          (∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
            IndGenAt (stj j hj).stage gm
              ((S.iters 0).projFilter ((S.iters 0).stage j hj) G₀)
              (isGeneric_congr_poset
                (pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj (hres j hj 0))
                ((S.iters 0).projFilter_generic _
                  ((S.iters 0).ord.isTransitive j hj) hG₀)) V₀) ∧
          (∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
            ElemExtAt (stj j hj).stage gm
              ((S.iters 0).projFilter ((S.iters 0).stage j hj) G₀)
              (isGeneric_congr_poset
                (pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj (hres j hj 0))
                ((S.iters 0).projFilter_generic _
                  ((S.iters 0).ord.isTransitive j hj) hG₀)) V₀)) :
    HasIndExt S params θ := by
  intro gm mp G₀ hG₀
  obtain ⟨V₀, hV₀m, hV₀X, hV₀c, hV₀_ind, hV₀_ext⟩ := hshared gm mp G₀ hG₀
  exact ⟨V₀, hV₀m, hV₀X, hV₀c,
    indGenAt_limit_uncountable_cof S mp stj hkinds hres hcof h0_mem_δ hpow_P0
      (hmp_prev gm mp) hG₀ hV₀_ind,
    elemExtAt_limit_uncountable_cof S mp stj hkinds hres hcof h0_mem_δ hpow_P0
      (hEmbN gm mp) (hemb_appN gm mp) (hmp_prev gm mp) hG₀ hV₀_ind hV₀_ext⟩

/-- Full uncountable-cofinality limit step on `IndExtState`, assembling all
fields (`towerRO`, `hasPosExt`, `sections`, `localizes`, and `ind_ext`). -/
@[nolint defsWithUnderscore]
def IndExtState.limit_uncountable_cof_full (S : RemapStageData s c P_tag δ)
    (params : ZFSet.{u}) (hparams : params ∈ s.middle.carrier)
    (stj : ∀ j, ∀ _hj : j ∈ δ, IndExtState s c P_tag j θ)
    (hkinds : ∀ j, ∀ hj : j ∈ δ, restrict S.kinds j = restrict (stj j hj).stage.kinds j)
    (hres : ∀ j, ∀ hj : j ∈ δ, ∀ m, restrict (S.books m) j = restrict ((stj j hj).stage.books m) j)
    (hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (h0_mem_δ : (∅ : ZFSet.{u}) ∈ δ)
    (hpow_P0 : powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hEmbN : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
      ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
      ∀ n, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
        apply (S.emb 0 n).fn p ∈ gm.middleSubmodel)
    (hmp_prev : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
      ∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
        ModelParams (stj j hj).stage (stj j hj).params gm ∧
        (∀ n, ((stj j hj).stage.emb 0 n).fn ∈ gm.middleSubmodel) ∧
        (∀ n, ∀ p ∈ ((stj j hj).stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
          apply ((stj j hj).stage.emb 0 n).fn p ∈ gm.middleSubmodel))
    (hshared : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
      ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
        ∃ V₀ ∈ s.middle.carrier, V₀ ⊆ c.X ∧ IsCountableIn s.middle.carrier V₀ ∧
          (∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
            IndGenAt (stj j hj).stage gm
              ((S.iters 0).projFilter ((S.iters 0).stage j hj) G₀)
              (isGeneric_congr_poset
                (pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj (hres j hj 0))
                ((S.iters 0).projFilter_generic _
                  ((S.iters 0).ord.isTransitive j hj) hG₀)) V₀) ∧
          (∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
            ElemExtAt (stj j hj).stage gm
              ((S.iters 0).projFilter ((S.iters 0).stage j hj) G₀)
              (isGeneric_congr_poset
                (pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj (hres j hj 0))
                ((S.iters 0).projFilter_generic _
                  ((S.iters 0).ord.isTransitive j hj) hG₀)) V₀)) :
    IndExtState s c P_tag δ θ :=
  IndExtState.limit_uncountable_cof S params hparams stj
    (fun j hj ↦ ⟨hkinds j hj, hres j hj⟩) hcof
    (hasIndExt_limit_uncountable_cof S params stj hkinds hres hcof h0_mem_δ hpow_P0
      hEmbN hemb_appN hmp_prev hshared)

end TopologyByExample.Forcing.CaptureWideModels
