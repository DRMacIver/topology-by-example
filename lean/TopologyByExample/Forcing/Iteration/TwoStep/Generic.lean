/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth

/-!
# Generic conditions of a two-step iteration

A pair is generic over a submodel `N` if its first entry is generic over `N` and forces the
second to be generic over `N[G]`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section TwoStepProper

/-- `PureDelta0` formula for `IsNGenericIn` (4 free vars: `0=Q_P, 1=Q_le, 2=N_G, 3=x`). -/
theorem pureDelta0_isNGeneric :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 3 ∈ ρ 0 ∧
      ∀ D ∈ ρ 2, (D ⊆ ρ 0 ∧ ∀ u ∈ ρ 0, ∃ d ∈ D, ZFSet.pair d u ∈ ρ 1) →
        ∀ v ∈ ρ 0, ZFSet.pair v (ρ 3) ∈ ρ 1 →
          ∃ a ∈ D, a ∈ ρ 2 ∧ ∃ w ∈ ρ 0, ZFSet.pair w v ∈ ρ 1 ∧ ZFSet.pair w a ∈ ρ 1) := by
  -- `0=Q_P, 1=Q_le, 2=N_G, 3=x`
  -- `ball 2 (D)`: `0=D, 1=Q_P, 2=Q_le, 3=N_G, 4=x`
  --   `ball 1 (u)`: `0=u, 1=D, 2=Q_P, 3=Q_le, 4=N_G, 5=x`
  --     `bex 1 (d)`: `0=d, 1=u, 2=D, 3=Q_P, 4=Q_le, 5=N_G, 6=x`
  --   `ball 1 (v)`: `0=v, 1=D, 2=Q_P, 3=Q_le, 4=N_G, 5=x`
  --     `bex 1 (a)`: `0=a, 1=v, 2=D, 3=Q_P, 4=Q_le, 5=N_G, 6=x`
  --       `bex 3 (w)`: `0=w, 1=a, 2=v, 3=D, 4=Q_P, 5=Q_le, 6=N_G, 7=x`
  exact (PureDelta0.mem 3 0).and
    (PureDelta0.ball 2
      (((PureDelta0.subset 0 1).and
        (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4)))).imp
      (PureDelta0.ball 1 ((PureDelta0.pair_mem 0 5 3).imp
        (PureDelta0.bex 1 ((PureDelta0.mem 0 5).and
          (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 2 5).and
            (PureDelta0.pair_mem 0 1 5)))))))))

/-- `𝒫^M(P.P) ∈ H(θ)^M` whenever `𝒫^M(twoStepP M P Q) ∈ H(θ)^M` and `P.P ∈ H(θ)^M`. -/
theorem twoStep_powerset_P_mem_heredCardLtIn (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {θ : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPH : P.P ∈ heredCardLtIn M.carrier θ)
    (hPowH : TransitiveModel.powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ) :
    TransitiveModel.powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hPInj2 : HasInjectionIn M.carrier P.P (twoStepP M P Q) :=
    ⟨(twoStepFstEmbedding M P Q).fn, (twoStepFstEmbedding M P Q).fn_mem,
      (twoStepFstEmbedding M P Q).isFunc, fun p₁ hp₁ p₂ hp₂ y _ h1 h2 => by
        have hfn := isFunction_of_isFunc (twoStepFstEmbedding M P Q).isFunc
        have h1' : y = ZFSet.pair p₁ Q.qOne :=
          (apply_eq_of_mem hfn h1).symm.trans (twoStepFstEmbedding_apply hp₁)
        have h2' : y = ZFSet.pair p₂ Q.qOne :=
          (apply_eq_of_mem hfn h2).symm.trans (twoStepFstEmbedding_apply hp₂)
        exact (ZFSet.pair_inj.mp (h1'.symm.trans h2')).1⟩
  obtain ⟨κ, hκθ, hPow2Inj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hPowH
  exact mem_heredCardLtIn_of_subset hθM hθReg hWθ (TransitiveModel.powersetIn_mem P.P_mem)
    (fun A hA => let ⟨hAM, hASub⟩ := (TransitiveModel.mem_powersetIn P.P_mem).mp hA
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hAM hPH hASub)
    ⟨κ, hκθ, hasInjectionIn_trans (TransitiveModel.powersetIn_mem P.P_mem)
      (TransitiveModel.powersetIn_mem (twoStepP_mem M P Q)) (hTrans hθM hκθ)
      (hasInjectionIn_powersetIn_of_hasInjectionIn P.P_mem (twoStepP_mem M P Q) hPInj2)
      hPow2Inj⟩

/-- Given a dense subset `D ∈ N` of `twoStepPoset M P Q`, the swapped `P`-name `D_dot = { (b, a) |
(a, b) ∈ D }` lies in `N` and evaluates in every `M[G]` to a dense subset of `Q.eval hG`. -/
theorem twoStep_swapDense_name (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {θ N D : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hDN : D ∈ N) (hDSub : D ⊆ twoStepP M P Q) (hDDense : (twoStepPoset M P Q).IsDense D) :
    ∃ D_dot ∈ M.carrier, IsName P.P D_dot ∧ D_dot ∈ heredCardLtIn M.carrier θ ∧ D_dot ∈ N ∧
      (∀ z, z ∈ D_dot ↔ ∃ a b, ZFSet.pair a b ∈ D ∧ z = ZFSet.pair b a) ∧
      (∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
        val G D_dot ⊆ (Q.eval hG).P ∧ (Q.eval hG).IsDense (val G D_dot)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hDH : D ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hDN
  have hDM : D ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hDH).1
  let D_dot := ZFSet.sep (fun pr => ∃ a b, ZFSet.pair a b ∈ D ∧ pr = ZFSet.pair b a)
    (ZFSet.prod Q.B P.P)
  have hD_dotM : D_dot ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a b, ZFSet.pair a b ∈ ρ 1 ∧ ρ 0 = ZFSet.pair b a) :=
      PureDelta0.bex_pair_mem 1 (PureDelta0.isPair 0 1 2)
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [D] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hDM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem Q.B_mem P.P_mem)
  have hD_dotMem : ∀ z, z ∈ D_dot ↔ ∃ a b, ZFSet.pair a b ∈ D ∧ z = ZFSet.pair b a := fun z => by
    unfold D_dot; rw [ZFSet.mem_sep]
    constructor
    · exact fun h => h.2
    · rintro ⟨a, b, habD, rfl⟩
      obtain ⟨haP, hbB, _⟩ := mem_twoStepP.mp (hDSub habD)
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hbB, haP⟩, a, b, habD, rfl⟩
  have hD_dotName : IsName P.P D_dot := isName_iff.mpr fun z hz => by
    obtain ⟨a, b, habD, rfl⟩ := (hD_dotMem z).mp hz
    obtain ⟨haP, hbB, _⟩ := mem_twoStepP.mp (hDSub habD)
    exact ⟨b, a, rfl, haP, Q.B_names b hbB⟩
  have hD_dotH : D_dot ∈ heredCardLtIn M.carrier θ := by
    have hSubH : D_dot ⊆ heredCardLtIn M.carrier θ := fun z hz => by
      obtain ⟨a, b, habD, rfl⟩ := (hD_dotMem z).mp hz
      have habH := hHTrans _ hDH habD
      have haH := hHTrans _ (hHTrans _ habH (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have hbH := hHTrans _ (hHTrans _ habH (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      exact pair_mem_heredCardLtIn hθM hθReg hWθ hbH haH
    obtain ⟨κ, hκθ, hDInj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hDH
    let sw := ZFSet.sep (fun pr => ∃ a b, ZFSet.pair a b ∈ D ∧
        pr = ZFSet.pair (ZFSet.pair a b) (ZFSet.pair b a)) (ZFSet.prod D D_dot)
    have hswM : sw ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ a b, ZFSet.pair a b ∈ ρ 1 ∧
            ∃ u v, ρ 0 = ZFSet.pair u v ∧ u = ZFSet.pair a b ∧ v = ZFSet.pair b a) :=
        PureDelta0.bex_pair_mem 1 (PureDelta0.bex_pair 2
          ((PureDelta0.isPair 3 2 1).and (PureDelta0.isPair 2 3 0)))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [D] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hDM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
        exact exists_congr fun a => exists_congr fun b => and_congr_right fun _ =>
          ⟨fun ⟨u, v, hp, hu, hv⟩ => by rw [hp, hu, hv],
           fun hp => ⟨ZFSet.pair a b, ZFSet.pair b a, hp, rfl, rfl⟩⟩)
        (TransitiveModel.prod_mem hDM hD_dotM)
    have hSurj : HasSurjectionIn M.carrier D D_dot := by
      refine ⟨sw, hswM, ⟨ZFSet.sep_subset, fun u hu => ?_⟩, fun v hv => ?_⟩
      · obtain ⟨a, _, b, _, rfl⟩ :=
          ZFSet.mem_prod.mp (ZFSet.sep_subset (show u ∈ twoStepP M P Q from hDSub hu))
        have hba : ZFSet.pair b a ∈ D_dot := (hD_dotMem _).mpr ⟨a, b, hu, rfl⟩
        refine ⟨ZFSet.pair b a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hba⟩,
          a, b, hu, rfl⟩, fun v hv => ?_⟩
        obtain ⟨_, a', b', _, hp⟩ := ZFSet.mem_sep.mp hv
        obtain ⟨hp1, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; rfl
      · obtain ⟨a, b, habD, rfl⟩ := (hD_dotMem v).mp hv
        exact ⟨ZFSet.pair a b, habD, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨habD, hv⟩,
          a, b, habD, rfl⟩⟩
    exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hD_dotM hSubH
      ⟨κ, hκθ, hasInjectionIn_trans hD_dotM hDM (hTrans hθM hκθ)
        (hasInjectionIn_of_hasSurjectionIn hD_dotM hDM hSurj) hDInj⟩
  have hD_dotN : D_dot ∈ N := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 0, ∃ a b, ZFSet.pair a b ∈ ρ 1 ∧ z = ZFSet.pair b a) ∧
        (∀ u ∈ ρ 1, ∀ a b, u = ZFSet.pair a b → ZFSet.pair b a ∈ ρ 0)) :=
      (PureDelta0.ball 0 (PureDelta0.bex_pair_mem 2 (PureDelta0.isPair 0 1 2))).and
        (PureDelta0.ball 1 (PureDelta0.ball_pair 0 (PureDelta0.pair_mem 0 1 3)))
    obtain ⟨φSw, _, hφSw⟩ := hRaw
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φSw) (ρ := fun _ => D)
      (fun _ => hDN) hD_dotH fun x hxH => ?_
    rw [hφSw { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by cases i <;> [exact hxH; exact hDH])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [hD_dotMem]
      exact ⟨h1 z, fun ⟨a, b, habD, hz⟩ => hz ▸ h2 _ habD a b rfl⟩
    · rintro rfl
      exact ⟨fun z hz => (hD_dotMem z).mp hz,
        fun u hu a b hab => (hD_dotMem _).mpr ⟨a, b, hab ▸ hu, rfl⟩⟩
  refine ⟨D_dot, hD_dotM, hD_dotName, hD_dotH, hD_dotN, hD_dotMem, fun G hG => ⟨fun y hy => ?_,
      fun u huP => ?_⟩⟩
  · obtain ⟨b, a, hba, haG, rfl⟩ := mem_val.mp hy
    obtain ⟨a', b', habD, hp⟩ := (hD_dotMem _).mp hba
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨_, hbB, hMem⟩ := mem_twoStepP.mp (hDSub habD)
    rw [Q.eval_P hG]
    exact (truth_mem hG (hTrans Q.B_mem hbB) Q.Q_P_mem (Q.B_names b hbB) Q.Q_P_name).mpr
      ⟨a, haG, hMem⟩
  · have huMG : u ∈ (M.extend P hG).carrier := (M.extend P hG).model.trans (Q.eval hG).P_mem huP
    obtain ⟨σ₀, hσ₀M, hσ₀N, hσ₀Val⟩ := huMG
    obtain ⟨p₁, hp₁G, hp₁Mem⟩ := (truth_mem hG hσ₀M Q.Q_P_mem hσ₀N Q.Q_P_name).mp
      (by rw [← Q.eval_P hG, hσ₀Val]; exact huP)
    obtain ⟨τ_u, hτ_uB, hp₁Eq⟩ := Q.B_full p₁ (hG.subset hp₁G) σ₀ hσ₀M hσ₀N hp₁Mem
    have hτ_uM := hTrans Q.B_mem hτ_uB
    have hτ_uVal : val G τ_u = u :=
      ((truth_eq hG hτ_uM hσ₀M (Q.B_names τ_u hτ_uB) hσ₀N).mpr ⟨p₁, hp₁G, hp₁Eq⟩).trans hσ₀Val
    have hp₁τ_u : ZFSet.pair p₁ τ_u ∈ twoStepP M P Q := by
      refine mem_twoStepP.mpr ⟨hG.subset hp₁G, hτ_uB, ?_⟩
      rw [forcesMem_iff_forall_generic M P (hG.subset hp₁G) hτ_uM Q.Q_P_mem
        (Q.B_names τ_u hτ_uB) Q.Q_P_name]
      intro K hK hp₁K
      rw [(truth_eq hK hτ_uM hσ₀M (Q.B_names τ_u hτ_uB) hσ₀N).mpr ⟨p₁, hp₁K, hp₁Eq⟩]
      exact (truth_mem hK hσ₀M Q.Q_P_mem hσ₀N Q.Q_P_name).mpr ⟨p₁, hp₁K, hp₁Mem⟩
    let Eu := ZFSet.sep (fun p' => ∃ τ' ∈ Q.B, ZFSet.pair p' τ' ∈ D ∧
        (twoStepPoset M P Q).Le (ZFSet.pair p' τ') (ZFSet.pair p₁ τ_u)) P.P
    have hEuM : Eu ∈ M.carrier := by
      have hp₁τM : ZFSet.pair p₁ τ_u ∈ M.carrier := hTrans (twoStepP_mem M P Q) hp₁τ_u
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ τ' ∈ ρ 1, ZFSet.pair (ρ 0) τ' ∈ ρ 2 ∧
            ∃ u ∈ ρ 2, u = ZFSet.pair (ρ 0) τ' ∧ ZFSet.pair u (ρ 3) ∈ ρ 4) :=
        PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and
          (PureDelta0.bex 3 ((PureDelta0.isPair 2 1 0).and (PureDelta0.pair_mem 0 5 6))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [Q.B, D, ZFSet.pair p₁ τ_u, twoStepLe M P Q]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact Q.B_mem
          · exact hDM
          · exact hp₁τM
          · exact twoStepLe_mem M P Q)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun τ' => and_congr_right fun _ => and_congr_right fun hIn => ?_
        exact ⟨fun ⟨u, _, hu, hle⟩ => hu ▸ hle,
          fun hle => ⟨ZFSet.pair (ρ 0) τ', hIn, rfl, hle⟩⟩) P.P_mem
    have hEuDense : P.IsDenseBelow p₁ Eu := fun p' hp'P hp'1 => by
      have hp'τ : ZFSet.pair p' τ_u ∈ twoStepP M P Q :=
        mem_twoStepP.mpr ⟨hp'P, hτ_uB, (mem_twoStepP.mp hp₁τ_u).2.2.mono hp'1⟩
      have hLe1 : (twoStepPoset M P Q).Le (ZFSet.pair p' τ_u) (ZFSet.pair p₁ τ_u) := by
        refine twoStepPoset_le_iff.mpr ⟨hp'τ, hp₁τ_u, hp'1, ?_⟩
        rw [forcesMem_iff_forall_generic M P hp'P (opairName_mem P.one_mem hτ_uM hτ_uM) Q.Q_le_mem
          (isName_opairName P.one_mem_P (Q.B_names τ_u hτ_uB) (Q.B_names τ_u hτ_uB)) Q.Q_le_name]
        intro K hK hp'K
        rw [val_opairName hK.one_mem, ← Q.eval_le hK]
        exact (Q.eval hK).le_refl _ (by
          rw [Q.eval_P hK]
          exact (truth_mem hK hτ_uM Q.Q_P_mem (Q.B_names τ_u hτ_uB) Q.Q_P_name).mpr
            ⟨p', hp'K, (mem_twoStepP.mp hp'τ).2.2⟩)
      obtain ⟨d, hdD, hdLe⟩ := hDDense _ hp'τ
      obtain ⟨p'', hp''P, τ', hτ'B, rfl⟩ :=
        ZFSet.mem_prod.mp (ZFSet.sep_subset (show d ∈ twoStepP M P Q from hDSub hdD))
      exact ⟨p'', ZFSet.mem_sep.mpr ⟨hp''P, τ', hτ'B, hdD, hdLe.trans hLe1⟩,
        (twoStepPoset_le_iff.mp hdLe).2.2.1⟩
    obtain ⟨p'', hp''G, hp''E, _⟩ := hG.meets_denseBelow hp₁G hEuM hEuDense
    obtain ⟨_, τ', hτ'B, hp''τ'D, hLe1⟩ := ZFSet.mem_sep.mp hp''E
    refine ⟨val G τ', mem_val.mpr ⟨τ', p'', (hD_dotMem _).mpr ⟨p'', τ', hp''τ'D, rfl⟩, hp''G, rfl⟩,
      ?_⟩
    change ZFSet.pair (val G τ') u ∈ (Q.eval hG).le
    rw [← hτ_uVal, Q.eval_le hG, ← val_opairName hG.one_mem]
    exact (truth_mem hG (opairName_mem P.one_mem (hTrans Q.B_mem hτ'B) hτ_uM) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names τ' hτ'B) (Q.B_names τ_u hτ_uB)) Q.Q_le_name).mpr
      ⟨p'', hp''G, (twoStepPoset_le_iff.mp hLe1).2.2.2⟩

/-- Given `η ∈ N` (a `P`-name) with `val G η ∈ val G D_dot` and `(N, P)`-generic `q ∈ G`, there are
`u ∈ G` and `(a, b) ∈ D ∩ N` with `u ≤ a` and `val G b = val G η`. -/
theorem twoStep_witness_pair_in_submodel (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {θ N D D_dot q η : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPowPH : TransitiveModel.powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N) (hDN : D ∈ N) (hDSub : D ⊆ twoStepP M P Q)
    (hD_dotM : D_dot ∈ M.carrier) (hD_dotName : IsName P.P D_dot)
    (hD_dotN : D_dot ∈ N)
    (hD_dotMem : ∀ z, z ∈ D_dot ↔ ∃ a b, ZFSet.pair a b ∈ D ∧ z = ZFSet.pair b a)
    (hqGen : IsNGenericIn M.carrier P N q)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hqG : q ∈ G)
    (hηN : η ∈ N) (hηName : IsName P.P η) (hηIn : val G η ∈ val G D_dot) :
    ∃ u ∈ G, ∃ a b, ZFSet.pair a b ∈ D ∧ ZFSet.pair a b ∈ N ∧
      P.Le u a ∧ b ∈ Q.B ∧ val G b = val G η := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH : P.P ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hPN
  have hLeH : P.le ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hLeN
  have hDH : D ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hDN
  have hDM : D ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hDH).1
  have hD_dotH : D_dot ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hD_dotN
  have hηH : η ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hηN
  have hηM : η ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hηH).1
  let Eη := ZFSet.sep (fun u =>
    (∀ w ∈ P.P, P.Le w u → ¬ ForcesMem P w η D_dot) ∨
    ∃ a ∈ P.P, ∃ b ∈ Q.B, ZFSet.pair a b ∈ D ∧ P.Le u a ∧ ForcesEq P u b η) P.P
  have hEηM : Eη ∈ M.carrier := by
    have hFM := definable3_forcesMem P
    have hFMη : Definable1 M.carrier (fun w => ForcesMem P w η D_dot) :=
      (((hFM.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hηM).spec hD_dotM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP1 : Definable1 M.carrier (fun u => ∀ w ∈ P.P, P.Le w u → ¬ ForcesMem P w η D_dot) :=
      (DefinablePred.ball_const hTrans P.P_mem
        ((P.delta0_le 0 1).toDefinable.imp hFMη.not)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hFEq := definable3_forcesEq P
    have hFEqη : Definable2 M.carrier (fun u b => ForcesEq P u b η) :=
      ((hFEq.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hηM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP2 : Definable1 M.carrier (fun u =>
        ∃ a ∈ P.P, ∃ b ∈ Q.B, ZFSet.pair a b ∈ D ∧ P.Le u a ∧ ForcesEq P u b η) :=
      (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.B_mem
        ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hDM 1 0).toDefinable.and
          ((P.delta0_le 2 1).toDefinable.and
            (hFEqη.reindex (fun | 0 => 2 | _ => 0)))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable ((hP1.or hP2).of_iff fun _ _ => Iff.rfl) P.P_mem
  have hEηH : Eη ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hEηM hPH ZFSet.sep_subset
  obtain ⟨φMem, hφMem⟩ := exists_formula_forcesMem (M := M.carrier)
  obtain ⟨φEq, hφEq⟩ := exists_formula_forcesEq (M := M.carrier)
  have hPF_mem : PureFormula (fun T ρ => Realize T φMem ρ) := ⟨φMem, fun _ _ _ _ => Iff.rfl⟩
  have hPF_eq : PureFormula (fun T ρ => Realize T φEq ρ) := ⟨φEq, fun _ _ _ _ => Iff.rfl⟩
  let shMem : ℕ → ℕ := fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 6 | _ => 5
  have hPF1 : PureFormula (fun T ρ =>
      ∀ w ∈ ρ 1, ZFSet.pair w (ρ 0) ∈ ρ 2 → ¬ Realize T φMem (envCons w ρ ∘ shMem)) :=
    PureFormula.ball 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.imp (hPF_mem.reindex shMem).not)
  let shEq : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 3 | 3 => 0 | _ => 8
  have hPF2 : PureFormula (fun T ρ =>
      ∃ pr ∈ ρ 3, ∃ a b, pr = ZFSet.pair a b ∧ ZFSet.pair (ρ 0) a ∈ ρ 2 ∧
        Realize T φEq (envCons b (envCons a (envCons pr ρ)) ∘ shEq)) :=
    PureFormula.bex 3 (PureFormula.bex_pair 0
      ((PureDelta0.pair_mem 3 1 5).toPureFormula.and (hPF_eq.reindex shEq)))
  obtain ⟨ψE, hψE⟩ := hPF1.or hPF2
  let paramsE : ℕ → ZFSet.{u} := fun
    | 0 => P.P | 1 => P.le | 2 => D | 3 => D_dot | _ => η
  have hParamsEN : ∀ i, paramsE i ∈ N := fun i => by
    rcases i with _ | _ | _ | _ | _ <;> assumption
  have hEηN : Eη ∈ N := by
    refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := ψE) hParamsEN hPN hEηH ZFSet.sep_subset
      fun u huP => ?_
    have huH : u ∈ heredCardLtIn M.carrier θ := hHTrans _ hPH huP
    rw [ZFSet.mem_sep, and_iff_right huP,
      hψE { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv)
        (envCons u paramsE) (fun i => by cases i <;> [exact huH; exact hEl.2.2.1 (hParamsEN _)])]
    simp only [envCons_zero, envCons_succ, paramsE]
    refine or_congr (forall_congr' fun w => imp_congr_right fun hwP => imp_congr_right fun _ =>
        not_congr ?_) ?_
    · exact (hφMem hθM hθReg hWθ P hPowPH hLeH (hHTrans _ hPH hwP) hηH hD_dotH _
        rfl rfl rfl rfl rfl fun k => by rcases k with _ | _ | _ | _ | _ <;>
          first | exact hPH | exact hLeH | exact hHTrans _ hPH hwP | exact hηH | exact hD_dotH).symm
    · constructor
      · rintro ⟨a, _, b, _, habD, hua, huEq⟩
        have hbH := hHTrans _ (hHTrans _ (hHTrans _ hDH habD) (ZFSet.mem_pair.mpr (Or.inr rfl)))
          (ZFSet.mem_pair.mpr (Or.inr rfl))
        refine ⟨ZFSet.pair a b, habD, a, b, rfl, hua, ?_⟩
        exact (hφEq hθM hθReg hWθ P hPowPH hLeH huH hbH hηH _ rfl rfl rfl rfl rfl fun k => by
          rcases k with _ | _ | _ | _ | _ <;>
            first | exact hPH | exact hLeH | exact huH | exact hbH | exact hηH).mpr huEq
      · rintro ⟨pr, hprD, a, b, rfl, hua, hR⟩
        obtain ⟨haP, hbB, _⟩ := mem_twoStepP.mp (hDSub hprD)
        have hbH := hHTrans _ (hHTrans _ (hHTrans _ hDH hprD) (ZFSet.mem_pair.mpr (Or.inr rfl)))
          (ZFSet.mem_pair.mpr (Or.inr rfl))
        exact ⟨a, haP, b, hbB, hprD, hua,
          (hφEq hθM hθReg hWθ P hPowPH hLeH huH hbH hηH _ rfl rfl rfl rfl rfl fun k => by
            rcases k with _ | _ | _ | _ | _ <;>
              first | exact hPH | exact hLeH | exact huH | exact hbH | exact hηH).mp hR⟩
  have hEηDense : P.IsDense Eη := fun u huP => by
    by_cases h : ∃ w ∈ P.P, P.Le w u ∧ ForcesMem P w η D_dot
    · obtain ⟨w, hwP, hwu, hwFM⟩ := h
      obtain ⟨K, hK, hwK⟩ := exists_generic M P hwP
      have hηK : val K η ∈ val K D_dot :=
        (truth_mem hK hηM hD_dotM hηName hD_dotName).mpr ⟨w, hwK, hwFM⟩
      obtain ⟨b, a, hba, haK, hEqK⟩ := mem_val.mp hηK
      obtain ⟨a', b', habD, hp⟩ := (hD_dotMem _).mp hba
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨haP, hbB, _⟩ := mem_twoStepP.mp (hDSub habD)
      obtain ⟨v₁, hv₁K, hv₁Eq⟩ :=
        (truth_eq hK (hTrans Q.B_mem hbB) hηM (Q.B_names b hbB) hηName).mp hEqK
      obtain ⟨v₂, hv₂K, hv₂w, hv₂a⟩ := hK.directed hwK haK
      obtain ⟨v, hvK, hv2, hv1⟩ := hK.directed hv₂K hv₁K
      exact ⟨v, ZFSet.mem_sep.mpr ⟨hK.subset hvK, Or.inr ⟨a, haP, b, hbB, habD,
        hv2.trans hv₂a, ForcesEq.mono hv₁Eq hv1⟩⟩, (hv2.trans hv₂w).trans hwu⟩
    · push Not at h
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inl h⟩, P.le_refl u huP⟩
  obtain ⟨u, huG, huEN⟩ := generic_meets_dense_inter_submodel P hEl.1 hEηM hEηN
    ZFSet.sep_subset hEηDense hqGen hG hqG
  obtain ⟨huE, huN⟩ := ZFSet.mem_inter.mp huEN
  have huH : u ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 huN
  rcases (ZFSet.mem_sep.mp huE).2 with huNo | ⟨a₀, _, b₀, _, hab₀D, hua₀, huEq₀⟩
  · exfalso
    obtain ⟨w₁, hw₁G, hw₁FM⟩ := (truth_mem hG hηM hD_dotM hηName hD_dotName).mp hηIn
    obtain ⟨w, hwG, hwu, hww₁⟩ := hG.directed huG hw₁G
    exact huNo w (hG.subset hwG) hwu (hw₁FM.mono hww₁)
  · obtain ⟨ψW, hψW⟩ := PureFormula.bex_pair 0
      ((PureDelta0.pair_mem 3 1 5).toPureFormula.and (hPF_eq.reindex shEq))
    let χPr : ZFFormula := (ZFFormula.mem 0 4).and ψW
    have hExH : ∃ pr ∈ heredCardLtIn M.carrier θ,
        Realize { z | z ∈ heredCardLtIn M.carrier θ } χPr (envCons pr (envCons u paramsE)) := by
      have hab₀H := hHTrans _ hDH hab₀D
      have hb₀H := hHTrans _ (hHTrans _ hab₀H (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      refine ⟨ZFSet.pair a₀ b₀, hab₀H, hab₀D, ?_⟩
      rw [hψW { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
        (fun i => by rcases i with _ | _ | i <;>
          [exact hab₀H; exact huH; exact hEl.2.2.1 (hParamsEN i)])]
      refine ⟨a₀, b₀, rfl, hua₀, ?_⟩
      exact (hφEq hθM hθReg hWθ P hPowPH hLeH huH hb₀H hηH _ rfl rfl rfl rfl rfl fun k => by
        rcases k with _ | _ | _ | _ | _ <;>
          first | exact hPH | exact hLeH | exact huH | exact hb₀H | exact hηH).mpr huEq₀
    obtain ⟨pr, hprN, hprReal⟩ := elemSubmodel_witness hEl.2.2
      (fun i => by cases i <;> [exact huN; exact hParamsEN _]) hExH
    have hprH : pr ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hprN
    have h2 := hprReal.2
    rw [hψW { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | i <;>
        [exact hprH; exact huH; exact hEl.2.2.1 (hParamsEN i)])] at h2
    obtain ⟨a, b, rfl, hua, hEqR⟩ := h2
    obtain ⟨_, hbB, _⟩ := mem_twoStepP.mp (hDSub hprReal.1)
    have hbH := hHTrans _ (hHTrans _ hprH (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (ZFSet.mem_pair.mpr (Or.inr rfl))
    have huEq : ForcesEq P u b η :=
      (hφEq hθM hθReg hWθ P hPowPH hLeH huH hbH hηH _ rfl rfl rfl rfl rfl fun k => by
        rcases k with _ | _ | _ | _ | _ <;>
          first | exact hPH | exact hLeH | exact huH | exact hbH | exact hηH).mp hEqR
    exact ⟨u, huG, a, b, hprReal.1, hprN, hua, hbB,
      (truth_eq hG (hTrans Q.B_mem hbB) hηM (Q.B_names b hbB) hηName).mpr ⟨u, huG, huEq⟩⟩

/-- Given `(q, τ) ∈ twoStepP` where `q` is `(N, P)`-generic and `q` forces `τ` to be `(N[G],
Q_G)`-generic, `(q, τ)` is `(N, twoStepPoset M P Q)`-generic. -/
theorem twoStep_isNGeneric_of_forced (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P)
    {θ N q τ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPowH : TransitiveModel.powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N)
    (hqτP : ZFSet.pair q τ ∈ twoStepP M P Q)
    (hqGen : IsNGenericIn M.carrier P N q)
    (hτGen : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), q ∈ G →
      IsNGenericIn (M.extend P hG).carrier (Q.eval hG) (genericSubmodel P N G) (val G τ)) :
    IsNGenericIn M.carrier (twoStepPoset M P Q) N (ZFSet.pair q τ) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hPH : P.P ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hPN
  have hPowPH := twoStep_powerset_P_mem_heredCardLtIn M P Q hθM hθReg hWθ hPH hPowH
  refine ⟨hqτP, fun D hDN hDSub hDDense x hxLe => ?_⟩
  obtain ⟨r, hrP, σ, hσB, rfl⟩ :=
    ZFSet.mem_prod.mp (ZFSet.sep_subset (show x ∈ twoStepP M P Q from hxLe.mem_left))
  have hrq : P.Le r q := (twoStepPoset_le_iff.mp hxLe).2.2.1
  obtain ⟨D_dot, hD_dotM, hD_dotName, _, hD_dotN, hD_dotMem, hD_dotVal⟩ :=
    twoStep_swapDense_name M P Q hθM hθReg hWθ hEl hDN hDSub hDDense
  obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
  have hqG : q ∈ G := hG.upward hrG hqGen.1 hrq
  have hDG_in_NG : val G D_dot ∈ genericSubmodel P N G :=
    (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨D_dot, hD_dotN, hD_dotName, rfl⟩
  have ⟨hDG_sub, hDG_dense⟩ := hD_dotVal G hG
  have hσLeτ : (Q.eval hG).Le (val G σ) (val G τ) := by
    have hτB := (mem_twoStepP.mp hqτP).2.1
    change ZFSet.pair (val G σ) (val G τ) ∈ (Q.eval hG).le
    rw [Q.eval_le hG, ← val_opairName hG.one_mem]
    exact (truth_mem hG (opairName_mem P.one_mem (hTrans Q.B_mem hσB) (hTrans Q.B_mem hτB))
      Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ hτB))
      Q.Q_le_name).mpr ⟨r, hrG, (twoStepPoset_le_iff.mp hxLe).2.2.2⟩
  obtain ⟨y, hyInt, z, hzP, hzσ, hzy⟩ :=
    (hτGen G hG hqG).2 (val G D_dot) hDG_in_NG hDG_sub hDG_dense (val G σ) hσLeτ
  obtain ⟨hyDG, hyNG⟩ := ZFSet.mem_inter.mp hyInt
  obtain ⟨η, hηN, hηName, hηVal⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hyNG
  obtain ⟨u, huG, a, b, hprD, hprN, hua, hbB, hbValEq⟩ :=
    twoStep_witness_pair_in_submodel M P Q hθM hθReg hWθ hPowPH hEl hPN hLeN hDN hDSub
      hD_dotM hD_dotName hD_dotN hD_dotMem hqGen hG hqG hηN hηName (hηVal.symm ▸ hyDG)
  have hbVal : val G b = y := hbValEq.trans hηVal
  obtain ⟨ζ₀, hζ₀M, hζ₀Name, hζ₀Val⟩ := (M.extend P hG).model.trans (Q.eval hG).P_mem hzP
  obtain ⟨w₁, hw₁G, hw₁Mem⟩ := (truth_mem hG hζ₀M Q.Q_P_mem hζ₀Name Q.Q_P_name).mp
    (by rw [← Q.eval_P hG, hζ₀Val]; exact hzP)
  obtain ⟨ζ, hζB, hw₁Eq⟩ := Q.B_full w₁ (hG.subset hw₁G) ζ₀ hζ₀M hζ₀Name hw₁Mem
  have hζM := hTrans Q.B_mem hζB
  have hζVal : val G ζ = z :=
    ((truth_eq hG hζM hζ₀M (Q.B_names ζ hζB) hζ₀Name).mpr ⟨w₁, hw₁G, hw₁Eq⟩).trans hζ₀Val
  obtain ⟨w₂, hw₂G, hw₂σ⟩ := (truth_mem hG (opairName_mem P.one_mem hζM (hTrans Q.B_mem hσB))
    Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names ζ hζB) (Q.B_names σ hσB))
    Q.Q_le_name).mp (by rw [val_opairName hG.one_mem, hζVal, ← Q.eval_le hG]; exact hzσ)
  obtain ⟨w₃, hw₃G, hw₃b⟩ := (truth_mem hG (opairName_mem P.one_mem hζM (hTrans Q.B_mem hbB))
    Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names ζ hζB) (Q.B_names b hbB))
    Q.Q_le_name).mp (by rw [val_opairName hG.one_mem, hζVal, hbVal, ← Q.eval_le hG]; exact hzy)
  obtain ⟨w₄, hw₄G, hw₄r, hw₄u⟩ := hG.directed hrG huG
  obtain ⟨w₅, hw₅G, hw₅4, hw₅1⟩ := hG.directed hw₄G hw₁G
  obtain ⟨w₆, hw₆G, hw₆5, hw₆2⟩ := hG.directed hw₅G hw₂G
  obtain ⟨w, hwG, hw6, hw3⟩ := hG.directed hw₆G hw₃G
  have hwζP : ZFSet.pair w ζ ∈ twoStepP M P Q := by
    refine mem_twoStepP.mpr ⟨hG.subset hwG, hζB, ?_⟩
    rw [forcesMem_iff_forall_generic M P (hG.subset hwG) hζM Q.Q_P_mem
      (Q.B_names ζ hζB) Q.Q_P_name]
    intro K hK hwK
    have hw₁K := hK.upward hwK (hG.subset hw₁G) ((hw6.trans hw₆5).trans hw₅1)
    rw [(truth_eq hK hζM hζ₀M (Q.B_names ζ hζB) hζ₀Name).mpr ⟨w₁, hw₁K, hw₁Eq⟩]
    exact (truth_mem hK hζ₀M Q.Q_P_mem hζ₀Name Q.Q_P_name).mpr ⟨w₁, hw₁K, hw₁Mem⟩
  exact ⟨ZFSet.pair a b, ZFSet.mem_inter.mpr ⟨hprD, hprN⟩, ZFSet.pair w ζ, hwζP,
    twoStepPoset_le_iff.mpr ⟨hwζP, hxLe.mem_left,
      ((hw6.trans hw₆5).trans hw₅4).trans hw₄r, hw₂σ.mono (hw6.trans hw₆2)⟩,
    twoStepPoset_le_iff.mpr ⟨hwζP, hDSub hprD,
      (((hw6.trans hw₆5).trans hw₅4).trans hw₄u).trans hua, hw₃b.mono hw3⟩⟩

end TwoStepProper

end TopologyByExample.Forcing
