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
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth

/-!
# Canonical names for the second poset

If a countable elementary submodel of `H(θ)` contains the two-step iteration, then it contains names
for the second poset and its order. If the power set of the iteration is in `H(θ)` and `θ` stays
regular, then the power set of the second poset in the extension is in `H(θ)` of the extension.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section TwoStepProper

/-- Canonical `P`-name `QP_N ∈ N` evaluating to `(Q.eval hG).P` in every `M[G]`. -/
theorem twoStep_canonical_QP_name (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {θ N : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (h2PN : twoStepP M P Q ∈ N) :
    ∃ QP_N ∈ M.carrier, IsName P.P QP_N ∧ HasInjectionIn M.carrier QP_N (twoStepP M P Q) ∧
      QP_N ∈ heredCardLtIn M.carrier θ ∧ QP_N ∈ N ∧
      (∀ z, z ∈ QP_N ↔ ∃ a b, ZFSet.pair a b ∈ twoStepP M P Q ∧ z = ZFSet.pair b a) ∧
      (∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), val G QP_N = (Q.eval hG).P) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have h2PH : twoStepP M P Q ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 h2PN
  let QP_N := ZFSet.sep (fun pr => ∃ a b, ZFSet.pair a b ∈ twoStepP M P Q ∧ pr = ZFSet.pair b a)
    (ZFSet.prod Q.B P.P)
  have hQP_NM : QP_N ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a b, ZFSet.pair a b ∈ ρ 1 ∧ ρ 0 = ZFSet.pair b a) :=
      PureDelta0.bex_pair_mem 1 (PureDelta0.isPair 0 1 2)
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [twoStepP M P Q] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ twoStepP_mem M P Q)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem Q.B_mem P.P_mem)
  have hQP_NMem : ∀ z, z ∈ QP_N ↔ ∃ a b, ZFSet.pair a b ∈ twoStepP M P Q ∧ z = ZFSet.pair b a :=
    fun z => by
      unfold QP_N; rw [ZFSet.mem_sep]
      constructor
      · exact fun h => h.2
      · rintro ⟨a, b, hab, rfl⟩
        obtain ⟨haP, hbB, _⟩ := mem_twoStepP.mp hab
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hbB, haP⟩, a, b, hab, rfl⟩
  have hQP_NName : IsName P.P QP_N := isName_iff.mpr fun z hz => by
    obtain ⟨a, b, hab, rfl⟩ := (hQP_NMem z).mp hz
    obtain ⟨haP, hbB, _⟩ := mem_twoStepP.mp hab
    exact ⟨b, a, rfl, haP, Q.B_names b hbB⟩
  have hQP_NInj2 : HasInjectionIn M.carrier QP_N (twoStepP M P Q) := by
    let sw := ZFSet.sep (fun pr => ∃ a b, ZFSet.pair a b ∈ twoStepP M P Q ∧
        pr = ZFSet.pair (ZFSet.pair b a) (ZFSet.pair a b)) (ZFSet.prod QP_N (twoStepP M P Q))
    have hswM : sw ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ a b, ZFSet.pair a b ∈ ρ 1 ∧
            ∃ u v, ρ 0 = ZFSet.pair u v ∧ u = ZFSet.pair b a ∧ v = ZFSet.pair a b) :=
        PureDelta0.bex_pair_mem 1 (PureDelta0.bex_pair 2
          ((PureDelta0.isPair 2 3 1).and (PureDelta0.isPair 3 2 0)))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [twoStepP M P Q] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ twoStepP_mem M P Q)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
        exact exists_congr fun a => exists_congr fun b => and_congr_right fun _ =>
          ⟨fun ⟨u, v, hp, hu, hv⟩ => by rw [hp, hu, hv],
           fun hp => ⟨ZFSet.pair b a, ZFSet.pair a b, hp, rfl, rfl⟩⟩)
        (TransitiveModel.prod_mem hQP_NM (twoStepP_mem M P Q))
    refine ⟨sw, hswM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ y _ h1 h2 => ?_⟩
    · obtain ⟨a, b, hab, rfl⟩ := (hQP_NMem z).mp hz
      refine ⟨ZFSet.pair a b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hab⟩,
        a, b, hab, rfl⟩, fun y hy => ?_⟩
      obtain ⟨_, a', b', _, hp⟩ := ZFSet.mem_sep.mp hy
      obtain ⟨hp1, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; rfl
    · obtain ⟨_, a₁, b₁, _, hp1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, a₂, b₂, _, hp2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, hp1'⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, hp2'⟩ := ZFSet.pair_inj.mp hp2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hp1'.symm.trans hp2'); rfl
  have hQP_NH : QP_N ∈ heredCardLtIn M.carrier θ := by
    obtain ⟨κ, hκθ, h2Inj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 h2PH
    refine mem_heredCardLtIn_of_subset hθM hθReg hWθ hQP_NM (fun z hz => ?_)
      ⟨κ, hκθ, hasInjectionIn_trans hQP_NM (twoStepP_mem M P Q) (hTrans hθM hκθ) hQP_NInj2 h2Inj⟩
    obtain ⟨a, b, hab, rfl⟩ := (hQP_NMem z).mp hz
    have habH := hHTrans _ h2PH hab
    exact pair_mem_heredCardLtIn hθM hθReg hWθ
      (hHTrans _ (hHTrans _ habH (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (hHTrans _ (hHTrans _ habH (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl))
  have hQP_NN : QP_N ∈ N := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 0, ∃ a b, ZFSet.pair a b ∈ ρ 1 ∧ z = ZFSet.pair b a) ∧
        (∀ u ∈ ρ 1, ∀ a b, u = ZFSet.pair a b → ZFSet.pair b a ∈ ρ 0)) :=
      (PureDelta0.ball 0 (PureDelta0.bex_pair_mem 2 (PureDelta0.isPair 0 1 2))).and
        (PureDelta0.ball 1 (PureDelta0.ball_pair 0 (PureDelta0.pair_mem 0 1 3)))
    obtain ⟨φSw, _, hφSw⟩ := hRaw
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φSw) (ρ := fun _ => twoStepP M P Q)
      (fun _ => h2PN) hQP_NH fun x hxH => ?_
    rw [hφSw { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by cases i <;> [exact hxH; exact h2PH])]
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => by
        rw [hQP_NMem]; exact ⟨h1 z, fun ⟨a, b, hab, hz⟩ => hz ▸ h2 _ hab a b rfl⟩,
      fun h => h ▸ ⟨fun z hz => (hQP_NMem z).mp hz,
        fun u hu a b hab => (hQP_NMem _).mpr ⟨a, b, hab ▸ hu, rfl⟩⟩⟩
  refine ⟨QP_N, hQP_NM, hQP_NName, hQP_NInj2, hQP_NH, hQP_NN, hQP_NMem, fun G hG => ?_⟩
  ext y; rw [mem_val, Q.eval_P hG]
  constructor
  · rintro ⟨b, a, hba, haG, rfl⟩
    obtain ⟨a', b', hab, hp⟩ := (hQP_NMem _).mp hba
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨_, hbB, hMem⟩ := mem_twoStepP.mp hab
    exact (truth_mem hG (hTrans Q.B_mem hbB) Q.Q_P_mem (Q.B_names b hbB) Q.Q_P_name).mpr
      ⟨a, haG, hMem⟩
  · intro hyP
    have hyMG : y ∈ (M.extend P hG).carrier :=
      (M.extend P hG).model.trans ⟨Q.qP, Q.Q_P_mem, Q.Q_P_name, rfl⟩ hyP
    obtain ⟨σ, hσM, hσN, hσVal⟩ := hyMG
    obtain ⟨a, haG, haMem⟩ := (truth_mem hG hσM Q.Q_P_mem hσN Q.Q_P_name).mp (hσVal.symm ▸ hyP)
    obtain ⟨b, hbB, haEq⟩ := Q.B_full a (hG.subset haG) σ hσM hσN haMem
    have hbM := hTrans Q.B_mem hbB
    have hab2 : ZFSet.pair a b ∈ twoStepP M P Q := by
      refine mem_twoStepP.mpr ⟨hG.subset haG, hbB, ?_⟩
      rw [forcesMem_iff_forall_generic M P (hG.subset haG) hbM Q.Q_P_mem
        (Q.B_names b hbB) Q.Q_P_name]
      intro K hK haK
      rw [(truth_eq hK hbM hσM (Q.B_names b hbB) hσN).mpr ⟨a, haK, haEq⟩]
      exact (truth_mem hK hσM Q.Q_P_mem hσN Q.Q_P_name).mpr ⟨a, haK, haMem⟩
    exact ⟨b, a, (hQP_NMem _).mpr ⟨a, b, hab2, rfl⟩, haG,
      ((truth_eq hG hbM hσM (Q.B_names b hbB) hσN).mpr ⟨a, haG, haEq⟩).trans hσVal⟩

/-- Definability of the map `((a₁, b₁), (a₂, b₂)) ↦ (opairName uTop b₁ b₂, a₁)`. -/
theorem definable2_twoStep_qleMap {M : Set ZFSet.{u}} [TransitiveModel M]
    {uTop : ZFSet.{u}} (huTopM : uTop ∈ M) :
    Definable2 M (fun u z =>
      ∃ a₁ b₁ a₂ b₂, u = ZFSet.pair (ZFSet.pair a₁ b₁) (ZFSet.pair a₂ b₂) ∧
        z = ZFSet.pair (opairName uTop b₁ b₂) a₁) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hOpU := definable3_opairName (M := M) huTopM
  have hEx : DefinablePred M (fun ρ =>
      ∃ x₁ ∈ M, ∃ x₂ ∈ M, ρ 0 = ZFSet.pair x₁ x₂ ∧
      ∃ a₁ ∈ M, ∃ b₁ ∈ M, x₁ = ZFSet.pair a₁ b₁ ∧
      ∃ a₂ ∈ M, ∃ b₂ ∈ M, x₂ = ZFSet.pair a₂ b₂ ∧
      ∃ op ∈ M, op = opairName uTop b₁ b₂ ∧ ρ 1 = ZFSet.pair op a₁) :=
    DefinablePred.ex (DefinablePred.ex
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (DefinablePred.ex (DefinablePred.ex
          ((Delta0Pred.isPair hTrans hNe 1 0 3).toDefinable.and
            (DefinablePred.ex (DefinablePred.ex
              ((Delta0Pred.isPair hTrans hNe 1 0 4).toDefinable.and
                (DefinablePred.ex
                  ((hOpU.reindex (fun | 0 => 3 | 1 => 1 | _ => 0)).and
                    (Delta0Pred.isPair hTrans hNe 0 4 8).toDefinable))))))))))
  refine hEx.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨x₁, _, x₂, _, hx0, a₁, _, b₁, _, rfl, a₂, _, b₂, _, rfl, op, _, rfl, hp⟩
    exact ⟨a₁, b₁, a₂, b₂, hx0, hp⟩
  · rintro ⟨a₁, b₁, a₂, b₂, huEq, hzEq⟩
    have h12 : ZFSet.pair a₁ b₁ ∈ M ∧ ZFSet.pair a₂ b₂ ∈ M := by
      have := huEq ▸ hρ 0
      exact ⟨hTrans (hTrans this (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
        hTrans (hTrans this (ZFSet.mem_pair.mpr (Or.inr rfl))) (ZFSet.mem_pair.mpr (Or.inr rfl))⟩
    have ha₁M := hTrans (hTrans h12.1 (ZFSet.mem_pair.mpr (Or.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
    have hb₁M := hTrans (hTrans h12.1 (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (ZFSet.mem_pair.mpr (Or.inr rfl))
    have ha₂M := hTrans (hTrans h12.2 (ZFSet.mem_pair.mpr (Or.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
    have hb₂M := hTrans (hTrans h12.2 (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (ZFSet.mem_pair.mpr (Or.inr rfl))
    exact ⟨ZFSet.pair a₁ b₁, h12.1, ZFSet.pair a₂ b₂, h12.2, huEq,
      a₁, ha₁M, b₁, hb₁M, rfl, a₂, ha₂M, b₂, hb₂M, rfl,
      opairName uTop b₁ b₂, opairName_mem huTopM hb₁M hb₂M, rfl, hzEq⟩

/-- Canonical `P`-name `Qle_N ∈ N` evaluating to `(Q.eval hG).le` in every `M[G]`. -/
theorem twoStep_canonical_Qle_name (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {θ N uTop QP_N : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (h2LeN : twoStepLe M P Q ∈ N)
    (huTopN : uTop ∈ N) (huTopP : uTop ∈ P.P) (huTopMax : ∀ v ∈ P.P, P.Le v uTop)
    (hQP_NMem : ∀ z, z ∈ QP_N ↔ ∃ a b, ZFSet.pair a b ∈ twoStepP M P Q ∧ z = ZFSet.pair b a)
    (hQP_NVal : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), val G QP_N = (Q.eval hG).P) :
    ∃ Qle_N ∈ M.carrier, Qle_N ∈ heredCardLtIn M.carrier θ ∧ IsName P.P Qle_N ∧ Qle_N ∈ N ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), val G Qle_N = (Q.eval hG).le := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have h2LeH : twoStepLe M P Q ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 h2LeN
  have hMapDef := definable2_twoStep_qleMap (M := M.carrier) (hTrans P.P_mem huTopP)
  obtain ⟨Qle_N, hQleM, hQleMem⟩ := TransitiveModel.replacement_of_definable hMapDef
    (twoStepLe_mem M P Q) fun u hu => by
      obtain ⟨_, a₁, ha₁P, b₁, hb₁B, a₂, _, b₂, hb₂B, rfl, _, _, _, _⟩ := ZFSet.mem_sep.mp hu
      refine ⟨ZFSet.pair (opairName uTop b₁ b₂) a₁,
        ⟨TransitiveModel.pair_mem (opairName_mem (hTrans P.P_mem huTopP)
          (hTrans Q.B_mem hb₁B) (hTrans Q.B_mem hb₂B)) (hTrans P.P_mem ha₁P),
          a₁, b₁, a₂, b₂, rfl, rfl⟩, fun z ⟨_, a₁', b₁', a₂', b₂', hEq, hz⟩ => ?_⟩
      obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2; exact hz
  have hQleIff : ∀ z, z ∈ Qle_N ↔ ∃ a₁ b₁ a₂ b₂,
      ZFSet.pair (ZFSet.pair a₁ b₁) (ZFSet.pair a₂ b₂) ∈ twoStepLe M P Q ∧
      z = ZFSet.pair (opairName uTop b₁ b₂) a₁ := fun z => by
    rw [hQleMem]
    constructor
    · rintro ⟨_, u, hu, a₁, b₁, a₂, b₂, rfl, hz⟩; exact ⟨a₁, b₁, a₂, b₂, hu, hz⟩
    · rintro ⟨a₁, b₁, a₂, b₂, hu, rfl⟩
      obtain ⟨_, _, ha₁P, _, hb₁B, _, _, _, hb₂B, hEq, _, _, _, _⟩ := ZFSet.mem_sep.mp hu
      obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact ⟨TransitiveModel.pair_mem (opairName_mem (hTrans P.P_mem huTopP)
        (hTrans Q.B_mem hb₁B) (hTrans Q.B_mem hb₂B)) (hTrans P.P_mem ha₁P),
        _, hu, a₁, b₁, a₂, b₂, rfl, rfl⟩
  have hQleH : Qle_N ∈ heredCardLtIn M.carrier θ := by
    have huTopH := hEl.2.2.1 huTopN
    have hSubH : Qle_N ⊆ heredCardLtIn M.carrier θ := fun z hz => by
      obtain ⟨a₁, b₁, a₂, b₂, hu, rfl⟩ := (hQleIff z).mp hz
      have huH := hHTrans _ h2LeH hu
      have h1H := hHTrans _ (hHTrans _ huH (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have h2H := hHTrans _ (hHTrans _ huH (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      have ha₁H := hHTrans _ (hHTrans _ h1H (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have hb₁H := hHTrans _ (hHTrans _ h1H (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      have hb₂H := hHTrans _ (hHTrans _ h2H (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      have hopH : opairName uTop b₁ b₂ ∈ heredCardLtIn M.carrier θ :=
        upair_mem_heredCardLtIn hθM hθReg hWθ
          (pair_mem_heredCardLtIn hθM hθReg hWθ
            (upair_mem_heredCardLtIn hθM hθReg hWθ
              (pair_mem_heredCardLtIn hθM hθReg hWθ hb₁H huTopH)
              (pair_mem_heredCardLtIn hθM hθReg hWθ hb₁H huTopH)) huTopH)
          (pair_mem_heredCardLtIn hθM hθReg hWθ
            (upair_mem_heredCardLtIn hθM hθReg hWθ
              (pair_mem_heredCardLtIn hθM hθReg hWθ hb₁H huTopH)
              (pair_mem_heredCardLtIn hθM hθReg hWθ hb₂H huTopH)) huTopH)
      exact pair_mem_heredCardLtIn hθM hθReg hWθ hopH ha₁H
    obtain ⟨κ, hκθ, hLeInj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 h2LeH
    let mp := ZFSet.sep (fun pr => ∃ u ∈ twoStepLe M P Q, ∃ z ∈ Qle_N, pr = ZFSet.pair u z ∧
        ∃ a₁ b₁ a₂ b₂, u = ZFSet.pair (ZFSet.pair a₁ b₁) (ZFSet.pair a₂ b₂) ∧
          z = ZFSet.pair (opairName uTop b₁ b₂) a₁) (ZFSet.prod (twoStepLe M P Q) Qle_N)
    have hmpM : mp ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans (twoStepLe_mem M P Q)
        (DefinablePred.bex_const hTrans hQleM
          ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
            (hMapDef.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ])
      (TransitiveModel.prod_mem (twoStepLe_mem M P Q) hQleM)
    have hSurj : HasSurjectionIn M.carrier (twoStepLe M P Q) Qle_N := by
      refine ⟨mp, hmpM, ⟨ZFSet.sep_subset, fun u hu => ?_⟩, fun z hz => ?_⟩
      · obtain ⟨_, a₁, _, b₁, _, a₂, _, b₂, _, rfl, _, _, _, _⟩ := ZFSet.mem_sep.mp hu
        have hzIn : ZFSet.pair (opairName uTop b₁ b₂) a₁ ∈ Qle_N :=
          (hQleIff _).mpr ⟨a₁, b₁, a₂, b₂, hu, rfl⟩
        refine ⟨ZFSet.pair (opairName uTop b₁ b₂) a₁, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hzIn⟩, _, hu, _, hzIn, rfl, a₁, b₁, a₂, b₂, rfl, rfl⟩,
          fun z' hz' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, a₁', b₁', a₂', b₂', huEq, hzEq⟩ := ZFSet.mem_sep.mp hz'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp huEq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2; exact hzEq
      · obtain ⟨a₁, b₁, a₂, b₂, hu, rfl⟩ := (hQleIff z).mp hz
        exact ⟨_, hu, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hz⟩,
          _, hu, _, hz, rfl, a₁, b₁, a₂, b₂, rfl, rfl⟩⟩
    exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hQleM hSubH
      ⟨κ, hκθ, hasInjectionIn_trans hQleM (twoStepLe_mem M P Q) (hTrans hθM hκθ)
        (hasInjectionIn_of_hasSurjectionIn hQleM (twoStepLe_mem M P Q) hSurj) hLeInj⟩
  have hQleName : IsName P.P Qle_N := isName_iff.mpr fun z hz => by
    obtain ⟨a₁, b₁, a₂, b₂, hu, rfl⟩ := (hQleIff z).mp hz
    obtain ⟨_, _, ha₁P, _, hb₁B, _, _, _, hb₂B, hEq, _, _, _, _⟩ := ZFSet.mem_sep.mp hu
    obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact ⟨opairName uTop b₁ b₂, a₁, rfl, ha₁P,
      isName_opairName huTopP (Q.B_names b₁ hb₁B) (Q.B_names b₂ hb₂B)⟩
  have hQleN : Qle_N ∈ N := by
    have hRaw1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ z ∈ ρ 0, ∃ u ∈ ρ 1, ∃ x₁ x₂, u = ZFSet.pair x₁ x₂ ∧
          ∃ a₁ b₁, x₁ = ZFSet.pair a₁ b₁ ∧ ∃ a₂ b₂, x₂ = ZFSet.pair a₂ b₂ ∧
          ∃ op a, z = ZFSet.pair op a ∧ a = a₁ ∧ op = opairName (ρ 2) b₁ b₂) :=
      PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex_pair 0
        (PureDelta0.bex_pair 1 (PureDelta0.bex_pair 2
          (PureDelta0.bex_pair 7 ((PureDelta0.eq 0 5).and
            (pureDelta0_isOpairName 12 4 2 1)))))))
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ u ∈ ρ 1, ∀ x₁ x₂, u = ZFSet.pair x₁ x₂ →
          ∀ a₁ b₁, x₁ = ZFSet.pair a₁ b₁ → ∀ a₂ b₂, x₂ = ZFSet.pair a₂ b₂ →
          ∃ z ∈ ρ 0, ∃ op a, z = ZFSet.pair op a ∧ a = a₁ ∧ op = opairName (ρ 2) b₁ b₂) :=
      PureDelta0.ball 1 (PureDelta0.ball_pair 0 (PureDelta0.ball_pair 1 (PureDelta0.ball_pair 2
        (PureDelta0.bex 7 (PureDelta0.bex_pair 0 ((PureDelta0.eq 0 6).and
          (pureDelta0_isOpairName 12 5 3 1)))))))
    obtain ⟨φQ, _, hφQ⟩ := hRaw1.and hRaw2
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φQ)
      (ρ := fun | 0 => twoStepLe M P Q | _ => uTop)
      (fun i => by cases i <;> [exact h2LeN; exact huTopN]) hQleH fun x hxH => ?_
    rw [hφQ { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | _ <;> [exact hxH; exact h2LeH; exact hEl.2.2.1 huTopN])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [hQleIff]
      constructor
      · intro hz
        obtain ⟨u, hu, x₁, x₂, rfl, a₁, b₁, rfl, a₂, b₂, rfl, op, a, rfl, haEq, rfl⟩ := h1 z hz
        exact ⟨a₁, b₁, a₂, b₂, hu, haEq ▸ rfl⟩
      · rintro ⟨a₁, b₁, a₂, b₂, hu, rfl⟩
        obtain ⟨z', hz', op, a, rfl, rfl, rfl⟩ := h2 _ hu _ _ rfl a₁ b₁ rfl a₂ b₂ rfl
        exact hz'
    · rintro rfl
      refine ⟨fun z hz => ?_, fun u hu x₁ x₂ h1 a₁ b₁ h2 a₂ b₂ h3 => ?_⟩
      · obtain ⟨a₁, b₁, a₂, b₂, hu, rfl⟩ := (hQleIff z).mp hz
        exact ⟨_, hu, _, _, rfl, a₁, b₁, rfl, a₂, b₂, rfl,
          opairName uTop b₁ b₂, a₁, rfl, rfl, rfl⟩
      · subst h1; subst h2; subst h3
        exact ⟨_, (hQleIff _).mpr ⟨a₁, b₁, a₂, b₂, hu, rfl⟩,
          opairName uTop b₁ b₂, a₁, rfl, rfl, rfl⟩
  refine ⟨Qle_N, hQleM, hQleH, hQleName, hQleN, fun G hG => ?_⟩
  have huTopG : uTop ∈ G := hG.upward hG.one_mem huTopP (huTopMax P.one P.one_mem_P)
  ext z; rw [mem_val]
  constructor
  · rintro ⟨op, a₁, hop, ha₁G, rfl⟩
    obtain ⟨a₁', b₁, a₂, b₂, hu, hp⟩ := (hQleIff _).mp hop
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rw [val_opairName huTopG, Q.eval_le hG]
    obtain ⟨_, _, hle, hQleF⟩ := twoStepPoset_le_iff.mp hu
    obtain ⟨_, hb₁B, _⟩ := mem_twoStepP.mp (twoStepPoset_le_iff.mp hu).1
    obtain ⟨_, hb₂B, _⟩ := mem_twoStepP.mp (twoStepPoset_le_iff.mp hu).2.1
    rw [← val_opairName hG.one_mem]
    exact (truth_mem hG (opairName_mem P.one_mem (hTrans Q.B_mem hb₁B) (hTrans Q.B_mem hb₂B))
      Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names b₁ hb₁B) (Q.B_names b₂ hb₂B))
      Q.Q_le_name).mpr ⟨a₁, ha₁G, hQleF⟩
  · intro hz
    obtain ⟨y₁, hy₁P, y₂, hy₂P, rfl⟩ := ZFSet.mem_prod.mp ((Q.eval hG).le_subset hz)
    obtain ⟨b₁, a₁, hba₁, ha₁G, hy₁Eq⟩ := mem_val.mp (hQP_NVal G hG ▸ hy₁P)
    obtain ⟨a₁', b₁', hab₁, hp₁⟩ := (hQP_NMem _).mp hba₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
    obtain ⟨b₂, a₂, hba₂, ha₂G, hy₂Eq⟩ := mem_val.mp (hQP_NVal G hG ▸ hy₂P)
    obtain ⟨a₂', b₂', hab₂, hp₂⟩ := (hQP_NMem _).mp hba₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂
    obtain ⟨_, hb₁B, hMem₁⟩ := mem_twoStepP.mp hab₁
    obtain ⟨_, hb₂B, hMem₂⟩ := mem_twoStepP.mp hab₂
    have hValLe : val G (opairName P.one b₁ b₂) ∈ val G Q.qLe := by
      rw [val_opairName hG.one_mem, hy₁Eq, hy₂Eq, ← Q.eval_le hG]; exact hz
    obtain ⟨a₃, ha₃G, ha₃Le⟩ := (truth_mem hG
      (opairName_mem P.one_mem (hTrans Q.B_mem hb₁B) (hTrans Q.B_mem hb₂B)) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names b₁ hb₁B) (Q.B_names b₂ hb₂B))
      Q.Q_le_name).mp hValLe
    obtain ⟨a₄, ha₄G, ha₄1, ha₄2⟩ := hG.directed ha₁G ha₂G
    obtain ⟨a, haG, ha4, ha3⟩ := hG.directed ha₄G ha₃G
    have haP := hG.subset haG
    have hab1' : ZFSet.pair a b₁ ∈ twoStepP M P Q :=
      mem_twoStepP.mpr ⟨haP, hb₁B, hMem₁.mono (ha4.trans ha₄1)⟩
    have hab2' : ZFSet.pair a b₂ ∈ twoStepP M P Q :=
      mem_twoStepP.mpr ⟨haP, hb₂B, hMem₂.mono (ha4.trans ha₄2)⟩
    have huLe : ZFSet.pair (ZFSet.pair a b₁) (ZFSet.pair a b₂) ∈ twoStepLe M P Q :=
      twoStepPoset_le_iff.mpr ⟨hab1', hab2', P.le_refl a haP, ha₃Le.mono ha3⟩
    exact ⟨opairName uTop b₁ b₂, a, (hQleIff _).mpr ⟨a, b₁, a, b₂, huLe, rfl⟩, haG,
      by rw [val_opairName huTopG, hy₁Eq, hy₂Eq]⟩

/-- `𝒫^{M[G]}((Q.eval hG).P) ∈ H(θ)^{M[G]}` whenever `𝒫^M(twoStepP M P Q) ∈ H(θ)^M`. -/
theorem twoStep_powerset_Q_mem_heredCardLtIn (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {θ QP_N : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPowH : TransitiveModel.powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ)
    (hQP_NM : QP_N ∈ M.carrier) (hQP_NName : IsName P.P QP_N)
    (hQP_NInj2 : HasInjectionIn M.carrier QP_N (twoStepP M P Q))
    (hQP_NMem : ∀ z, z ∈ QP_N ↔ ∃ a b, ZFSet.pair a b ∈ twoStepP M P Q ∧ z = ZFSet.pair b a)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hθRegG : IsRegularCardinalIn (M.extend P hG).carrier θ)
    (hQPHG : (Q.eval hG).P ∈ heredCardLtIn (M.extend P hG).carrier θ)
    (hQP_NVal : val G QP_N = (Q.eval hG).P) :
    TransitiveModel.powersetIn (M.extend P hG).carrier (Q.eval hG).P ∈
      heredCardLtIn (M.extend P hG).carrier θ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  have hθMG : θ ∈ MG := subset_genericExtension P hG.one_mem hθM
  have hPowQPM : TransitiveModel.powersetIn M.carrier QP_N ∈ M.carrier :=
    TransitiveModel.powersetIn_mem hQP_NM
  have hPowQPMG : TransitiveModel.powersetIn M.carrier QP_N ∈ MG :=
    subset_genericExtension P hG.one_mem hPowQPM
  have hPowQMG : TransitiveModel.powersetIn MG (Q.eval hG).P ∈ MG :=
    TransitiveModel.powersetIn_mem (Q.eval hG).P_mem
  obtain ⟨E, hEM, hEName, hEVal⟩ := exists_evalGraph_name P hPowQPM
  have hEgMG : val G E ∈ MG := ⟨E, hEM, hEName, rfl⟩
  have hSubH : TransitiveModel.powersetIn MG (Q.eval hG).P ⊆ heredCardLtIn MG θ := fun X hX =>
    subset_mem_heredCardLtIn_of_mem hθMG hθRegG.1
      ((TransitiveModel.mem_powersetIn (Q.eval hG).P_mem).mp hX).1
      hQPHG ((TransitiveModel.mem_powersetIn (Q.eval hG).P_mem).mp hX).2
  let F := ZFSet.sep (fun pr => ∃ S ∈ TransitiveModel.powersetIn M.carrier QP_N,
      ∃ X ∈ TransitiveModel.powersetIn MG (Q.eval hG).P,
        pr = ZFSet.pair S X ∧ pr ∈ val G E)
    (ZFSet.prod (TransitiveModel.powersetIn M.carrier QP_N)
      (TransitiveModel.powersetIn MG (Q.eval hG).P))
  have hFMG : F ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ S ∈ ρ 1, ∃ X ∈ ρ 2, ρ 0 = ZFSet.pair S X ∧ ρ 0 ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 2 5)))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [TransitiveModel.powersetIn M.carrier QP_N,
       TransitiveModel.powersetIn MG (Q.eval hG).P, val G E] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hPowQPMG hPowQMG)
  have hSurj : HasSurjectionIn MG (dom F) (TransitiveModel.powersetIn MG (Q.eval hG).P) := by
    refine ⟨F, hFMG, ⟨fun pr hpr => ?_, fun S hS => ?_⟩, fun X hX => ?_⟩
    · obtain ⟨_, S, _, X, hX, rfl, _⟩ := ZFSet.mem_sep.mp hpr
      exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨X, hpr⟩, hX⟩
    · obtain ⟨X, hSX⟩ := mem_dom.mp hS
      refine ⟨X, hSX, fun X' hSX' => ?_⟩
      obtain ⟨_, _, _, _, _, _, hE1⟩ := ZFSet.mem_sep.mp hSX
      obtain ⟨_, _, _, _, _, _, hE2⟩ := ZFSet.mem_sep.mp hSX'
      obtain ⟨S₁, _, _, hp1⟩ := (hEVal hG.one_mem _).mp hE1
      obtain ⟨S₂, _, _, hp2⟩ := (hEVal hG.one_mem _).mp hE2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2; rfl
    · obtain ⟨hXMG, hXSub⟩ := (TransitiveModel.mem_powersetIn (Q.eval hG).P_mem).mp hX
      obtain ⟨Xdot, hXdotM, hXdotName, hXdotVal⟩ := hXMG
      let S := ZFSet.sep (fun pr => ∃ b a, pr = ZFSet.pair b a ∧ ForcesMem P a b Xdot) QP_N
      have hSM : S ∈ M.carrier := by
        have hFM := definable3_forcesMem P
        have hFMX : Definable2 M.carrier (fun a b => ForcesMem P a b Xdot) :=
          ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hXdotM).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
        have hP : Definable1 M.carrier (fun pr => ∃ b ∈ M.carrier, ∃ a ∈ M.carrier,
            pr = ZFSet.pair b a ∧ ForcesMem P a b Xdot) :=
          (DefinablePred.ex (DefinablePred.ex
            ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
              (hFMX.reindex (fun | 0 => 0 | _ => 1))))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
        have hP' : Definable1 M.carrier (fun pr =>
            ∃ b a, pr = ZFSet.pair b a ∧ ForcesMem P a b Xdot) :=
          hP.of_iff fun ρ hρ =>
            ⟨fun ⟨b, _, a, _, hp, hF⟩ => ⟨b, a, hp, hF⟩,
             fun ⟨b, a, hp, hF⟩ => ⟨b, hTrans (hTrans (hp ▸ hρ 0)
               (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
               a, hTrans (hTrans (hp ▸ hρ 0) (ZFSet.mem_pair.mpr (Or.inr rfl)))
                 (ZFSet.mem_pair.mpr (Or.inr rfl)), hp, hF⟩⟩
        exact TransitiveModel.sep_mem_of_definable hP' hQP_NM
      have hSInPow : S ∈ TransitiveModel.powersetIn M.carrier QP_N :=
        (TransitiveModel.mem_powersetIn hQP_NM).mpr ⟨hSM, ZFSet.sep_subset⟩
      have hSName : IsName P.P S := isName_iff.mpr fun z hz =>
        isName_iff.mp hQP_NName z (ZFSet.sep_subset hz)
      have hSVal : val G S = X := by
        ext y; rw [mem_val]
        constructor
        · rintro ⟨b, a, hbaS, haG, rfl⟩
          obtain ⟨hbaQ, b', a', hp, hFM⟩ := ZFSet.mem_sep.mp hbaS
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨_, _, hab2, hp2⟩ := (hQP_NMem _).mp hbaQ
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
          have hbB := (mem_twoStepP.mp hab2).2.1
          rw [← hXdotVal]
          exact (truth_mem hG (hTrans Q.B_mem hbB) hXdotM (Q.B_names b hbB) hXdotName).mpr
            ⟨a, haG, hFM⟩
        · intro hyX
          obtain ⟨b, a₁, hba₁, ha₁G, hyEq⟩ := mem_val.mp (hQP_NVal ▸ hXSub hyX)
          obtain ⟨_, _, hab₁, hp₁⟩ := (hQP_NMem _).mp hba₁
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
          have hbB := (mem_twoStepP.mp hab₁).2.1
          obtain ⟨a₂, ha₂G, ha₂FM⟩ := (truth_mem hG (hTrans Q.B_mem hbB) hXdotM
            (Q.B_names b hbB) hXdotName).mp (by rw [hyEq, hXdotVal]; exact hyX)
          obtain ⟨a, haG, ha1, ha2⟩ := hG.directed ha₁G ha₂G
          have hab : ZFSet.pair a b ∈ twoStepP M P Q :=
            mem_twoStepP.mpr ⟨hG.subset haG, hbB, (mem_twoStepP.mp hab₁).2.2.mono ha1⟩
          exact ⟨b, a, ZFSet.mem_sep.mpr ⟨(hQP_NMem _).mpr ⟨a, b, hab, rfl⟩,
            b, a, rfl, ha₂FM.mono ha2⟩, haG, hyEq⟩
      have hSXF : ZFSet.pair S X ∈ F := ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hSInPow, hX⟩, S, hSInPow, X, hX, rfl,
          (hEVal hG.one_mem _).mpr ⟨S, hSInPow, hSName, hSVal ▸ rfl⟩⟩
      exact ⟨S, mem_dom.mpr ⟨X, hSXF⟩, hSXF⟩
  obtain ⟨κ, hκθ, hPow2Inj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hPowH
  have hPowQPInj : HasInjectionIn M.carrier (TransitiveModel.powersetIn M.carrier QP_N) κ :=
    hasInjectionIn_trans hPowQPM (TransitiveModel.powersetIn_mem (twoStepP_mem M P Q))
      (hTrans hθM hκθ) (hasInjectionIn_powersetIn_of_hasInjectionIn hQP_NM (twoStepP_mem M P Q)
        hQP_NInj2) hPow2Inj
  have hDomSub : dom F ⊆ TransitiveModel.powersetIn M.carrier QP_N := fun S hS => by
    obtain ⟨X, hSX⟩ := mem_dom.mp hS
    exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hSX).1).1
  exact mem_heredCardLtIn_of_subset hθMG hθRegG hWθ hPowQMG hSubH
    ⟨κ, hκθ, hasInjectionIn_trans hPowQMG (dom_mem hFMG)
      (subset_genericExtension P hG.one_mem (hTrans hθM hκθ))
      (hasInjectionIn_of_hasSurjectionIn hPowQMG (dom_mem hFMG) hSurj)
      (hasInjectionIn_trans (dom_mem hFMG) hPowQPMG
        (subset_genericExtension P hG.one_mem (hTrans hθM hκθ))
        (hasInjectionIn_of_subset (dom_mem hFMG) hDomSub)
        (let ⟨f, hfM, hfI⟩ := hPowQPInj; ⟨f, subset_genericExtension P hG.one_mem hfM, hfI⟩))⟩

/-- Definability of the predicate used for mixing a generic second coordinate. -/
theorem definable2_twoStep_coordPred (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {φNG : ZFFormula} {N_dot τ₀ : ZFSet.{u}}
    (hN_dotM : N_dot ∈ M.carrier) (hτ₀M : τ₀ ∈ M.carrier) :
    Definable2 M.carrier (fun r σ =>
      ForcesMem P r σ Q.qP ∧
      ForcesMem P r (opairName P.one σ τ₀) Q.qLe ∧
      Forces P φNG r (fun | 0 => Q.qP | 1 => Q.qLe | 2 => N_dot | _ => σ)) := by
  have : TransitiveModel M.carrier := M.model
  have hFM := definable3_forcesMem P
  have hFM1 : Definable2 M.carrier (fun r σ => ForcesMem P r σ Q.qP) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec Q.Q_P_mem).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hOp := definable3_opairName (M := M.carrier) P.one_mem
  have hFMle : Definable2 M.carrier (fun r op => ForcesMem P r op Q.qLe) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec Q.Q_le_mem).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hFM2 : Definable2 M.carrier (fun r σ => ForcesMem P r (opairName P.one σ τ₀) Q.qLe) := by
    have hOpT : DefinablePred M.carrier (fun ρ => ρ 0 = opairName P.one (ρ 2) τ₀) :=
      ((hOp.reindex (fun | 0 => 3 | 1 => 0 | _ => 1)).spec hτ₀M).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hEx : DefinablePred M.carrier (fun ρ =>
        ∃ op ∈ M.carrier, op = opairName P.one (ρ 1) τ₀ ∧ ForcesMem P (ρ 0) op Q.qLe) :=
      DefinablePred.ex (hOpT.and (hFMle.reindex (fun | 0 => 1 | _ => 0)))
    exact hEx.of_iff fun ρ hρ =>
      ⟨fun ⟨op, _, hop, hF⟩ => by dsimp only; rw [← hop]; exact hF,
       fun hF => ⟨opairName P.one (ρ 1) τ₀, opairName_mem P.one_mem (hρ 1) hτ₀M, rfl, hF⟩⟩
  have hFNG : Definable2 M.carrier (fun r σ =>
      Forces P φNG r (fun | 0 => Q.qP | 1 => Q.qLe | 2 => N_dot | _ => σ)) := by
    obtain ⟨ψ, ηs, hηs, hψ⟩ := definable_forces P φNG
    let ps : ℕ → ZFSet.{u} := fun | 0 => Q.qP | 1 => Q.qLe | _ => N_dot
    have hpsM : ∀ i, ps i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _ <;> [exact Q.Q_P_mem; exact Q.Q_le_mem; exact hN_dotM]
    refine ⟨ψ.reindex (fun n =>
      if n = 0 then 0
      else if n = 2 then 2 * (2 * 0) + 1
      else if n = 4 then 2 * (2 * 1) + 1
      else if n = 6 then 2 * (2 * 2) + 1
      else if n % 2 = 0 then 2
      else 2 * (2 * (n / 2) + 1) + 1),
      interleave ps ηs, interleave_mem hpsM hηs, fun ζ hζ => ?_⟩
    rw [realize_reindex]
    have hcomp : interleave ζ (interleave ps ηs) ∘ (fun n =>
        if n = 0 then 0
        else if n = 2 then 2 * (2 * 0) + 1
        else if n = 4 then 2 * (2 * 1) + 1
        else if n = 6 then 2 * (2 * 2) + 1
        else if n % 2 = 0 then 2
        else 2 * (2 * (n / 2) + 1) + 1) =
      interleave (envCons (ζ 0) (fun | 0 => Q.qP | 1 => Q.qLe | 2 => N_dot | _ => ζ 1)) ηs := by
      funext n
      rcases Nat.even_or_odd' n with ⟨k, rfl | rfl⟩
      · rcases k with _ | _ | _ | _ | m
        · simp only [mul_zero, zero_add, mul_one, Nat.reduceMul, Nat.reduceAdd,
            Function.comp_apply, interleave, ↓reduceIte, Nat.zero_mod, Nat.zero_div, envCons_zero]
        · simp only [mul_zero, zero_add, mul_one, Nat.reduceMul, Nat.reduceAdd,
            Function.comp_apply, interleave, OfNat.ofNat_ne_zero, ↓reduceIte, Nat.mod_succ,
            one_ne_zero, Nat.reduceDiv, Nat.zero_mod, Nat.zero_div, Nat.mod_self, Order.lt_two_iff,
            zero_le, Nat.div_self, envCons_succ, ps]
        · simp only [mul_zero, zero_add, mul_one, Nat.reduceMul, Nat.reduceAdd,
            Function.comp_apply, interleave, OfNat.ofNat_ne_zero, ↓reduceIte, Nat.reduceEqDiff,
            Nat.reduceMod, one_ne_zero, Nat.reduceDiv, Nat.mod_self, Order.lt_two_iff, zero_le,
            Nat.div_self, envCons_succ, ps]
        · simp only [mul_zero, zero_add, mul_one, Nat.reduceMul, Nat.reduceAdd,
            Function.comp_apply, interleave, OfNat.ofNat_ne_zero, ↓reduceIte, Nat.reduceEqDiff,
            Nat.reduceMod, one_ne_zero, Nat.reduceDiv, envCons_succ, ps]
        · have h1 : 2 * (m + 4) ≠ 0 := by omega
          have h2 : 2 * (m + 4) ≠ 2 := by omega
          have h3 : 2 * (m + 4) ≠ 4 := by omega
          have h4 : 2 * (m + 4) ≠ 6 := by omega
          have h5 : (2 * (m + 4)) % 2 = 0 := by omega
          simp only [mul_zero, zero_add, mul_one, Nat.reduceMul, Nat.reduceAdd,
              Function.comp_apply, interleave, h1, ↓reduceIte, h2, h3, h4, h5, Nat.mod_self,
              Order.lt_two_iff, zero_le, Nat.div_self, ne_eq, OfNat.ofNat_ne_zero,
              not_false_eq_true, mul_div_cancel_left₀, envCons_succ]
      · have h2 : 2 * k + 1 ≠ 2 := by omega
        have h3 : 2 * k + 1 ≠ 4 := by omega
        have h4 : 2 * k + 1 ≠ 6 := by omega
        have h6 : (2 * k + 1) / 2 = k := by omega
        simp only [mul_zero, zero_add, mul_one, Nat.reduceMul, Nat.reduceAdd, Function.comp_apply,
            Nat.add_eq_zero_iff, mul_eq_zero, OfNat.ofNat_ne_zero, false_or, one_ne_zero,
            and_false, ↓reduceIte, h2, h3, h4, Nat.mul_add_mod_self_left, Nat.mod_succ, h6,
            interleave_odd]
    rw [hcomp]
    exact hψ (envCons (ζ 0) (fun | 0 => Q.qP | 1 => Q.qLe | 2 => N_dot | _ => ζ 1))
      (fun i => by
        rcases i with _ | _ | _ | _ | i <;>
          [exact hζ 0; exact Q.Q_P_mem; exact Q.Q_le_mem; exact hN_dotM; exact hζ 1])
  exact (hFM1.and (hFM2.and hFNG)).of_iff fun _ _ => Iff.rfl

end TwoStepProper

end TopologyByExample.Forcing
