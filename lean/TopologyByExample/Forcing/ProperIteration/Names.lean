/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Lift
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Canonical names for an iterand

An isomorphism of elementary submodels which fixes the two-step iteration `P * Q` and its order
fixes canonical `P`-names for the set of conditions of `Q` and for its order. So the lifted
isomorphism fixes `Q` in the extension.

The construction of the name for the order repeats the one in the properness proof for two-step
iterations, written by Gemini (Google's AI model) under the direction of David R. MacIver, and
keeps its explicit description.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

/-- The canonical name for the order of the iterand consists of the pairs read from the order of
the two-step iteration. -/
private def IsOrderName (L T uTop : ZFSet.{u}) : Prop :=
  ∀ z, z ∈ L ↔ ∃ a₁ b₁ a₂ b₂, ZFSet.pair (ZFSet.pair a₁ b₁) (ZFSet.pair a₂ b₂) ∈ T ∧
    z = ZFSet.pair (opairName uTop b₁ b₂) a₁

private theorem isOrderName_formula : ∃ R : (ℕ → ZFSet.{u}) → Prop, PureDelta0 R ∧
    ∀ ρ, R ρ ↔ IsOrderName (ρ 0) (ρ 1) (ρ 2) := by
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
  refine ⟨_, hRaw1.and hRaw2, fun ρ ↦ ?_⟩
  constructor
  · rintro ⟨h1, h2⟩ z
    constructor
    · intro hz
      obtain ⟨u, hu, x₁, x₂, rfl, a₁, b₁, rfl, a₂, b₂, rfl, op, a, rfl, haEq, rfl⟩ := h1 z hz
      exact ⟨a₁, b₁, a₂, b₂, hu, haEq ▸ rfl⟩
    · rintro ⟨a₁, b₁, a₂, b₂, hu, rfl⟩
      obtain ⟨z', hz', op, a, rfl, rfl, rfl⟩ := h2 _ hu _ _ rfl a₁ b₁ rfl a₂ b₂ rfl
      exact hz'
  · intro hQleIff
    refine ⟨fun z hz => ?_, fun u hu x₁ x₂ h1 a₁ b₁ h2 a₂ b₂ h3 => ?_⟩
    · obtain ⟨a₁, b₁, a₂, b₂, hu, rfl⟩ := (hQleIff z).mp hz
      exact ⟨_, hu, _, _, rfl, a₁, b₁, rfl, a₂, b₂, rfl,
        opairName (ρ 2) b₁ b₂, a₁, rfl, rfl, rfl⟩
    · subst h1; subst h2; subst h3
      exact ⟨_, (hQleIff _).mpr ⟨a₁, b₁, a₂, b₂, hu, rfl⟩,
        opairName (ρ 2) b₁ b₂, a₁, rfl, rfl, rfl⟩

private theorem order_name (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {θ N uTop QP_N : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (h2LeN : twoStepLe M P Q ∈ N)
    (huTopN : uTop ∈ N) (huTopP : uTop ∈ P.P) (huTopMax : ∀ v ∈ P.P, P.Le v uTop)
    (hQP_NMem : ∀ z, z ∈ QP_N ↔ ∃ a b, ZFSet.pair a b ∈ twoStepP M P Q ∧ z = ZFSet.pair b a)
    (hQP_NVal : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), val G QP_N = (Q.eval hG).P) :
    ∃ Qle_N ∈ N, IsName P.P Qle_N ∧ IsOrderName Qle_N (twoStepLe M P Q) uTop ∧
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
  have hQleIff : IsOrderName Qle_N (twoStepLe M P Q) uTop := fun z => by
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
    obtain ⟨R, ⟨φ, -, hφ⟩, hR⟩ := isOrderName_formula.{u}
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φ)
      (ρ := fun | 0 => twoStepLe M P Q | _ => uTop)
      (fun i => by cases i <;> [exact h2LeN; exact huTopN]) hQleH fun x hxH => ?_
    rw [hφ { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | _ <;> [exact hxH; exact h2LeH; exact hEl.2.2.1 huTopN]),
      hR]
    exact ⟨fun h => ZFSet.ext fun z => (h z).trans (hQleIff z).symm, fun h => h ▸ hQleIff⟩
  refine ⟨Qle_N, hQleN, hQleName, hQleIff, fun G hG => ?_⟩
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

/-- Names in the first submodel, fixed by the isomorphism, for the iterand and its order. -/
theorem iterand_names (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P)
    {θ K₁ K₂ h : ZFSet.{u}} (H : IsoPair M.carrier θ K₁ K₂ h) (ho : P.one = ∅)
    (h2 : twoStepP M P Q ∈ K₁) (h2L : twoStepLe M P Q ∈ K₁)
    (hh2 : apply h (twoStepP M P Q) = twoStepP M P Q)
    (hh2L : apply h (twoStepLe M P Q) = twoStepLe M P Q) :
    (∃ A ∈ K₁, IsName P.P A ∧ HasInjectionIn M.carrier A (twoStepP M P Q) ∧ apply h A = A ∧
      (∀ z, z ∈ A ↔ ∃ a b, ZFSet.pair a b ∈ twoStepP M P Q ∧ z = ZFSet.pair b a) ∧
      ∀ G (hG : IsGeneric P G), val G A = (Q.eval hG).P) ∧
    ∃ L ∈ K₁, IsName P.P L ∧ apply h L = L ∧
      ∀ G (hG : IsGeneric P G), val G L = (Q.eval hG).le := by
  have := M.model
  have hoK : P.one ∈ K₁ := ho ▸ elemSubmodel_empty_mem H.mem H.regular H.omega H.left.2.2 ⟨_, h2⟩
  have hoh : apply h P.one = P.one := by
    refine H.fix hoK ?_
    rw [ho]
    exact heredCardLtIn_isTransitive aleph1In_mem isCardinalIn_aleph1In _
      (omega_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In omega_mem_aleph1In)
      ZFSet.omega_zero
  obtain ⟨A, -, hAn, hAi, -, hAK, hAm, hAv⟩ :=
    twoStep_canonical_QP_name M P Q H.mem H.regular H.omega H.left h2
  obtain ⟨L, hLK, hLn, hLm, hLv⟩ := order_name M P Q H.mem H.regular H.omega H.left h2L hoK
    P.one_mem_P P.le_one hAm hAv
  refine ⟨⟨A, hAK, hAn, hAi, ?_, hAm, hAv⟩, L, hLK, hLn, ?_, hLv⟩
  · have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        (∀ z ∈ ρ 0, ∃ a b, ZFSet.pair a b ∈ ρ 1 ∧ z = ZFSet.pair b a) ∧
        ∀ a b, ZFSet.pair a b ∈ ρ 1 → ∃ z ∈ ρ 0, z = ZFSet.pair b a) :=
      (PureDelta0.ball 0 (PureDelta0.bex_pair_mem 2 (PureDelta0.isPair 0 1 2))).and
        (PureDelta0.ball_pair_mem 1 (PureDelta0.bex 2 (PureDelta0.isPair 1 2 0)))
    obtain ⟨h₁, h₂⟩ := (H.transfer hR (ρ := fun | 0 => A | _ => twoStepP M P Q)
      (by rintro (_ | _) <;> assumption)).mp
        ⟨fun z hz ↦ (hAm z).mp hz, fun a b hab ↦ ⟨_, (hAm _).mpr ⟨a, b, hab, rfl⟩, rfl⟩⟩
    simp only [hh2] at h₁ h₂
    ext z
    rw [hAm]
    refine ⟨h₁ z, ?_⟩
    rintro ⟨a, b, hab, rfl⟩
    obtain ⟨z, hz, rfl⟩ := h₂ a b hab
    exact hz
  · obtain ⟨R, hR, hRi⟩ := isOrderName_formula.{u}
    let ρ : ℕ → ZFSet.{u} := fun | 0 => L | 1 => twoStepLe M P Q | _ => P.one
    have ht := (hRi _).mp ((H.transfer hR (ρ := ρ) (by rintro (_ | _ | _) <;> assumption)).mp
      ((hRi ρ).mpr hLm))
    simp only [ρ, hh2L, hoh] at ht
    exact ZFSet.ext fun z ↦ (ht z).trans (hLm z).symm

end TopologyByExample.Forcing.ProperIteration
