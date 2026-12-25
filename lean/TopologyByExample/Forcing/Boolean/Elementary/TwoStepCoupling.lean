/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.TwoStep

/-!
# `IsElemGeneric` coupling and `ElemBridge` absoluteness for Boolean operations

1. `IsElemGeneric` projection across `TwoStep.split` (`twoStep_isElemGeneric_fst`,
   `twoStep_split_isElemGeneric_fst`) and `CompleteEmbedding.quotientStage`
   (`quotientStage_isElemGeneric_preimage`, `quotientStage_isElemGeneric_fst`).
2. `ElemBridge` absoluteness for `P.hull`, `P.openCode` (`compl`, `inf`),
   `CompleteEmbedding.imageCode`, `CompleteEmbedding.mapCode`, and `internalRetract`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel ForcingPoset

/-! ### 1. `IsElemGeneric` coupling across `TwoStep.split` and `quotientStage` -/

/-- Projecting a `K`-generic filter on `twoStepPoset M P D` gives a `K`-generic filter on `P`. -/
theorem twoStep_isElemGeneric_fst {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (D : ForcedPosetData M P) {θ K : ZFSet.{u}}
    (hK : ElemModel M.carrier θ K)
    (hPK : P.P ∈ K) (hPL : P.le ∈ K) (h1P : P.one ∈ K)
    (hTK : (twoStepPoset M P D).P ∈ K) (hTL : (twoStepPoset M P D).le ∈ K)
    (hIF : (twoStepFstEmbedding M P D).fn ∈ K)
    {L : Set ZFSet.{u}} (hL : IsElemGeneric (twoStepPoset M P D) K L) :
    IsElemGeneric P K { p | p ∈ (twoStepFstEmbedding M P D).preimage L ∧ p ∈ K } :=
  isElemGeneric_preimage (twoStepFstEmbedding M P D) hK hPK hPL h1P hTK hTL hIF hL

/-- `TwoStep.split` preserves `IsElemGeneric` on the first coordinate. -/
theorem twoStep_split_isElemGeneric_fst {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (D : ForcedPosetData M P) {θ K : ZFSet.{u}}
    (hK : ElemModel M.carrier θ K)
    (hPK : P.P ∈ K) (hPL : P.le ∈ K) (h1P : P.one ∈ K)
    (hTK : (twoStepPoset M P D).P ∈ K) (hTL : (twoStepPoset M P D).le ∈ K)
    (hIF : (twoStepFstEmbedding M P D).fn ∈ K)
    (L : { L : Set ZFSet.{u} // IsGeneric (twoStepPoset M P D) L })
    (hL : IsElemGeneric (twoStepPoset M P D) K { s | s ∈ L.val ∧ s ∈ K }) :
    IsElemGeneric P K { p | p ∈ (TwoStep.split D L).1.val ∧ p ∈ K } := by
  have h1 := twoStep_isElemGeneric_fst D hK hPK hPL h1P hTK hTL hIF hL
  convert h1 using 1
  ext p; constructor
  · rintro ⟨⟨hpP, hpL⟩, hpK⟩; exact ⟨⟨hpP, hpL, hK.lookup hIF hpK⟩, hpK⟩
  · rintro ⟨⟨hpP, hpL, _⟩, hpK⟩; exact ⟨⟨hpP, hpL⟩, hpK⟩

/-- Projecting a `K`-generic filter on `Q.booleanPoset` along `i.quotientStageEmbedding`
gives a `K`-generic filter on `i.quotientStage.total`. -/
theorem quotientStage_isElemGeneric_preimage {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
    (i : CompleteEmbedding P Q) {θ K : ZFSet.{u}}
    (hK : ElemModel M.carrier θ K)
    (hSK : i.quotientStage.total.P ∈ K) (hSL : i.quotientStage.total.le ∈ K)
    (h1S : i.quotientStage.total.one ∈ K)
    (hBK : Q.booleanPoset.P ∈ K) (hBL : Q.booleanPoset.le ∈ K)
    (hIF : i.quotientStageEmbedding.fn ∈ K)
    {G : Set ZFSet.{u}} (hG : IsElemGeneric Q.booleanPoset K G) :
    IsElemGeneric i.quotientStage.total K
      { s | s ∈ i.quotientStageEmbedding.preimage G ∧ s ∈ K } :=
  isElemGeneric_preimage i.quotientStageEmbedding hK hSK hSL h1S hBK hBL hIF hG

/-- Projecting a `K`-generic filter on `i.quotientStage.total` to the prefix `P`. -/
theorem quotientStage_isElemGeneric_fst {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
    (i : CompleteEmbedding P Q) {θ K : ZFSet.{u}}
    (hK : ElemModel M.carrier θ K)
    (hPK : P.P ∈ K) (hPL : P.le ∈ K) (h1P : P.one ∈ K)
    (hSK : i.quotientStage.total.P ∈ K) (hSL : i.quotientStage.total.le ∈ K)
    (hIF : i.quotientStage.first.fn ∈ K)
    {L : Set ZFSet.{u}} (hL : IsElemGeneric i.quotientStage.total K L) :
    IsElemGeneric P K { p | p ∈ i.quotientStage.first.preimage L ∧ p ∈ K } :=
  isElemGeneric_preimage i.quotientStage.first hK hPK hPL h1P hSK hSL hIF hL

/-! ### 2. `ElemBridge` absoluteness for Boolean operations -/

section BridgeAbsoluteness

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {θ K s : ZFSet.{u}} (b : ElemBridge V W θ K)
  {P : ForcingPoset V} {Q : ForcingPoset W}

/-- `ElemBridge` commutes with `hull`. -/
theorem bridge_hull (hPK : P.P ∈ K) (hPL : P.le ∈ K) (hsK : s ∈ K)
    (hPm : b.map P.P = Q.P) (hLm : b.map P.le = Q.le) :
    b.map (P.hull s) = Q.hull (b.map s) := by
  have hH := hull_mem_model b.source hPK hPL hsK
  have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ p ∈ ρ 0, p ∈ ρ 2 ∧ ∀ q ∈ ρ 2, ZFSet.pair q p ∈ ρ 3 →
        ∃ r ∈ ρ 1, ∃ u ∈ ρ 2, ZFSet.pair u q ∈ ρ 3 ∧ ZFSet.pair u r ∈ ρ 3) ∧
      (∀ p ∈ ρ 2, (∀ q ∈ ρ 2, ZFSet.pair q p ∈ ρ 3 →
        ∃ r ∈ ρ 1, ∃ u ∈ ρ 2, ZFSet.pair u q ∈ ρ 3 ∧ ZFSet.pair u r ∈ ρ 3) → p ∈ ρ 0) := by
    pure_delta0
  have hL : (∀ p ∈ P.hull s, p ∈ P.P ∧ ∀ q ∈ P.P, P.Le q p →
      ∃ r ∈ s, ∃ u ∈ P.P, P.Le u q ∧ P.Le u r) ∧
      (∀ p ∈ P.P, (∀ q ∈ P.P, P.Le q p →
        ∃ r ∈ s, ∃ u ∈ P.P, P.Le u q ∧ P.Le u r) → p ∈ P.hull s) :=
    ⟨fun _ hp ↦ mem_hull.mp hp, fun _ hp h ↦ mem_hull.mpr ⟨hp, h⟩⟩
  have hR := (b.test hD0 [P.hull s, s, P.P, P.le] (by simp [hH, hsK, hPK, hPL])).mp hL
  simp only [List.map_cons, List.map_nil, envOfList, List.getD_cons_zero,
    List.getD_cons_succ, hPm, hLm] at hR
  ext p
  exact ⟨fun hp ↦ mem_hull.mpr (hR.1 p hp), fun hp ↦ hR.2 p (mem_hull.mp hp).1 (mem_hull.mp hp).2⟩

/-- `ElemBridge` commutes with `openCode` complementation. -/
theorem bridge_openCode_compl {a : P.Values} {a' : Q.Values}
    (hPK : P.P ∈ K) (hPL : P.le ∈ K) (haK : P.openCode a ∈ K)
    (hPm : b.map P.P = Q.P) (hLm : b.map P.le = Q.le)
    (ham : b.map (P.openCode a) = Q.openCode a') :
    b.map (P.openCode aᶜ) = Q.openCode a'ᶜ := by
  have hC := openCode_compl_mem_model b.source hPK hPL haK
  have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ p ∈ ρ 0, p ∈ ρ 2 ∧ ∀ q ∈ ρ 1, ZFSet.pair q p ∉ ρ 3) ∧
      (∀ p ∈ ρ 2, (∀ q ∈ ρ 1, ZFSet.pair q p ∉ ρ 3) → p ∈ ρ 0) := by
    pure_delta0
  have hL : (∀ p ∈ P.openCode aᶜ, p ∈ P.P ∧ ∀ q ∈ P.openCode a, ¬ P.Le q p) ∧
      (∀ p ∈ P.P, (∀ q ∈ P.openCode a, ¬ P.Le q p) → p ∈ P.openCode aᶜ) := by
    rw [P.openCode_compl]
    exact ⟨fun _ hp ↦ ZFSet.mem_sep.mp hp, fun _ hp h ↦ ZFSet.mem_sep.mpr ⟨hp, h⟩⟩
  have hR := (b.test hD0 [P.openCode aᶜ, P.openCode a, P.P, P.le]
    (by simp [hC, haK, hPK, hPL])).mp hL
  simp only [List.map_cons, List.map_nil, envOfList, List.getD_cons_zero,
    List.getD_cons_succ, hPm, hLm, ham] at hR
  rw [Q.openCode_compl]
  ext p
  exact ⟨fun hp ↦ ZFSet.mem_sep.mpr (hR.1 p hp),
    fun hp ↦ hR.2 p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩

/-- `ElemBridge` commutes with `openCode` intersection. -/
theorem bridge_openCode_inf {a₁ a₂ : P.Values} {a₁' a₂' : Q.Values}
    (h1K : P.openCode a₁ ∈ K) (h2K : P.openCode a₂ ∈ K)
    (h1m : b.map (P.openCode a₁) = Q.openCode a₁')
    (h2m : b.map (P.openCode a₂) = Q.openCode a₂') :
    b.map (P.openCode (a₁ ⊓ a₂)) = Q.openCode (a₁' ⊓ a₂') := by
  have hI := openCode_inf_mem_model b.source h1K h2K
  have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ p ∈ ρ 0, p ∈ ρ 1 ∧ p ∈ ρ 2) ∧ (∀ p ∈ ρ 1, p ∈ ρ 2 → p ∈ ρ 0) := by
    pure_delta0
  have hL : (∀ p ∈ P.openCode (a₁ ⊓ a₂), p ∈ P.openCode a₁ ∧ p ∈ P.openCode a₂) ∧
      (∀ p ∈ P.openCode a₁, p ∈ P.openCode a₂ → p ∈ P.openCode (a₁ ⊓ a₂)) := by
    rw [P.openCode_inf]
    exact ⟨fun _ hp ↦ ZFSet.mem_inter.mp hp, fun _ h1 h2 ↦ ZFSet.mem_inter.mpr ⟨h1, h2⟩⟩
  have hR := (b.test hD0 [P.openCode (a₁ ⊓ a₂), P.openCode a₁, P.openCode a₂]
    (by simp [hI, h1K, h2K])).mp hL
  simp only [List.map_cons, List.map_nil, envOfList, List.getD_cons_zero,
    List.getD_cons_succ, h1m, h2m] at hR
  rw [Q.openCode_inf]
  ext p
  exact ⟨fun hp ↦ ZFSet.mem_inter.mpr (hR.1 p hp),
    fun hp ↦ hR.2 p (ZFSet.mem_inter.mp hp).1 (ZFSet.mem_inter.mp hp).2⟩

/-- `ElemBridge` commutes with `CompleteEmbedding.imageCode`. -/
theorem bridge_imageCode {P' : ForcingPoset V} {Q' : ForcingPoset W}
    (i : CompleteEmbedding P P') (j : CompleteEmbedding Q Q')
    (hP'K : P'.P ∈ K) (hIF : i.fn ∈ K) (hsK : s ∈ K)
    (hP'm : b.map P'.P = Q'.P) (hIm : b.map i.fn = j.fn) :
    b.map (i.imageCode s) = j.imageCode (b.map s) := by
  have hI := imageCode_mem_model i b.source hP'K hIF hsK
  have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ q ∈ ρ 0, q ∈ ρ 2 ∧ ∃ p ∈ ρ 1, ZFSet.pair p q ∈ ρ 3) ∧
      (∀ q ∈ ρ 2, (∃ p ∈ ρ 1, ZFSet.pair p q ∈ ρ 3) → q ∈ ρ 0) := by
    pure_delta0
  have hL : (∀ q ∈ i.imageCode s, q ∈ P'.P ∧ ∃ p ∈ s, ZFSet.pair p q ∈ i.fn) ∧
      (∀ q ∈ P'.P, (∃ p ∈ s, ZFSet.pair p q ∈ i.fn) → q ∈ i.imageCode s) :=
    ⟨fun _ hq ↦ i.mem_imageCode.mp hq, fun _ hq h ↦ i.mem_imageCode.mpr ⟨hq, h⟩⟩
  have hR := (b.test hD0 [i.imageCode s, s, P'.P, i.fn] (by simp [hI, hsK, hP'K, hIF])).mp hL
  simp only [List.map_cons, List.map_nil, envOfList, List.getD_cons_zero,
    List.getD_cons_succ, hP'm, hIm] at hR
  ext q
  exact ⟨fun hq ↦ j.mem_imageCode.mpr (hR.1 q hq),
    fun hq ↦ hR.2 q (j.mem_imageCode.mp hq).1 (j.mem_imageCode.mp hq).2⟩

/-- `ElemBridge` commutes with `CompleteEmbedding.mapCode`. -/
theorem bridge_mapCode {P' : ForcingPoset V} {Q' : ForcingPoset W}
    (i : CompleteEmbedding P P') (j : CompleteEmbedding Q Q')
    (hP'K : P'.P ∈ K) (hP'L : P'.le ∈ K) (hIF : i.fn ∈ K) (hsK : s ∈ K)
    (hP'm : b.map P'.P = Q'.P) (hP'Lm : b.map P'.le = Q'.le) (hIm : b.map i.fn = j.fn) :
    b.map (i.mapCode s) = j.mapCode (b.map s) := by
  change b.map (P'.hull (i.imageCode s)) = Q'.hull (j.imageCode (b.map s))
  rw [bridge_hull b hP'K hP'L (imageCode_mem_model i b.source hP'K hIF hsK) hP'm hP'Lm,
    bridge_imageCode b i j hP'K hIF hsK hP'm hIm]

private theorem mem_retract_code_iff {U : Set ZFSet.{u}} [TransitiveModel U]
    {A B : ForcingPoset U} (k : CompleteEmbedding A B) (a : B.completion) (p : ZFSet.{u}) :
    p ∈ A.openCode (k.internalRetract a).val ↔
      p ∈ A.P ∧ ∀ r ∈ A.P, A.Le r p →
        ∃ q ∈ B.openCode a.val, ∃ u ∈ B.P, ∃ t ∈ B.P,
          ZFSet.pair r t ∈ k.fn ∧ B.Le u t ∧ B.Le u q := by
  have hiff (r : ZFSet.{u}) (hrP : r ∈ A.P) :
      (∃ q ∈ B.openCode a.val, ∃ u ∈ B.P, ∃ t ∈ B.P,
        ZFSet.pair r t ∈ k.fn ∧ B.Le u t ∧ B.Le u q) ↔
      k.values (RO.principal (A.cond r hrP)) ⊓ a.val ≠ ⊥ := by
    rw [k.values_cond hrP]
    constructor
    · rintro ⟨q, hq, u, huB, t, _, hrt, hut, huq⟩
      have hteq : t = apply k.fn r := (apply_eq_of_mem (isFunction_of_isFunc k.isFunc) hrt).symm
      exact RO.ne_bot_iff.mpr ⟨B.cond u huB, RO.mem_of_le (hteq ▸ hut) (RO.mem_principal _),
        (B.mem_openCode huB).mp (B.openCode_down hq huq)⟩
    · intro hne
      obtain ⟨u, hu⟩ := RO.ne_bot_iff.mp hne
      obtain ⟨hu1, hu2⟩ := RO.mem_inf.mp hu
      obtain ⟨v, hvu, hvr⟩ := RO.mem_principal_iff.mp hu1 u le_rfl
      have hvB := (OrderDual.ofDual v).property
      exact ⟨_, (B.mem_openCode hvB).mpr (RO.mem_of_le hvu hu2), _, hvB,
        apply k.fn r, k.apply_mem_P hrP, k.graph_pair hrP, hvr, B.le_refl _ hvB⟩
  constructor
  · intro hp
    have hpP := A.openCode_subset _ hp
    exact ⟨hpP, fun r hrP hrp ↦ (hiff r hrP).mpr
      ((k.mem_retract _).mp ((A.mem_openCode hpP).mp hp) (A.cond r hrP) hrp)⟩
  · rintro ⟨hpP, h⟩
    refine (A.mem_openCode hpP).mpr ((k.mem_retract _).mpr fun r hr ↦ ?_)
    exact (hiff _ (OrderDual.ofDual r).property).mp (h _ (OrderDual.ofDual r).property hr)

/-- `ElemBridge` commutes with `CompleteEmbedding.internalRetract` on open codes. -/
theorem bridge_retract_openCode {P' : ForcingPoset V} {Q' : ForcingPoset W}
    (i : CompleteEmbedding P P') (j : CompleteEmbedding Q Q')
    {a : P'.completion} {a' : Q'.completion}
    (hPK : P.P ∈ K) (hPL : P.le ∈ K) (hP'K : P'.P ∈ K) (hP'L : P'.le ∈ K)
    (hIF : i.fn ∈ K) (haK : P'.openCode a.val ∈ K)
    (hPm : b.map P.P = Q.P) (hPLm : b.map P.le = Q.le)
    (hP'm : b.map P'.P = Q'.P) (hP'Lm : b.map P'.le = Q'.le)
    (hIm : b.map i.fn = j.fn) (ham : b.map (P'.openCode a.val) = Q'.openCode a'.val) :
    b.map (P.openCode (i.internalRetract a).val) = Q.openCode (j.internalRetract a').val := by
  have hRet := retract_openCode_mem_model i b.source hPK hPL hP'K hP'L hIF haK
  have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ p ∈ ρ 0, p ∈ ρ 1 ∧ ∀ r ∈ ρ 1, ZFSet.pair r p ∈ ρ 2 →
        ∃ q ∈ ρ 3, ∃ u ∈ ρ 4, ∃ t ∈ ρ 4,
          ZFSet.pair r t ∈ ρ 5 ∧ ZFSet.pair u t ∈ ρ 6 ∧ ZFSet.pair u q ∈ ρ 6) ∧
      (∀ p ∈ ρ 1, (∀ r ∈ ρ 1, ZFSet.pair r p ∈ ρ 2 →
        ∃ q ∈ ρ 3, ∃ u ∈ ρ 4, ∃ t ∈ ρ 4,
          ZFSet.pair r t ∈ ρ 5 ∧ ZFSet.pair u t ∈ ρ 6 ∧ ZFSet.pair u q ∈ ρ 6) → p ∈ ρ 0) := by
    pure_delta0
  have hL := (show (∀ p ∈ P.openCode (i.internalRetract a).val,
      p ∈ P.P ∧ ∀ r ∈ P.P, P.Le r p →
        ∃ q ∈ P'.openCode a.val, ∃ u ∈ P'.P, ∃ t ∈ P'.P,
          ZFSet.pair r t ∈ i.fn ∧ P'.Le u t ∧ P'.Le u q) ∧
      (∀ p ∈ P.P, (∀ r ∈ P.P, P.Le r p →
        ∃ q ∈ P'.openCode a.val, ∃ u ∈ P'.P, ∃ t ∈ P'.P,
          ZFSet.pair r t ∈ i.fn ∧ P'.Le u t ∧ P'.Le u q) →
        p ∈ P.openCode (i.internalRetract a).val) from
    ⟨fun _ hp ↦ (mem_retract_code_iff i a _).mp hp,
     fun _ hp h ↦ (mem_retract_code_iff i a _).mpr ⟨hp, h⟩⟩)
  have hR := (b.test hD0 [P.openCode (i.internalRetract a).val, P.P, P.le,
      P'.openCode a.val, P'.P, i.fn, P'.le]
    (by simp [hRet, hPK, hPL, haK, hP'K, hIF, hP'L])).mp hL
  simp only [List.map_cons, List.map_nil, envOfList, List.getD_cons_zero,
    List.getD_cons_succ, hPm, hPLm, ham, hP'm, hIm, hP'Lm] at hR
  ext p
  exact ⟨fun hp ↦ (mem_retract_code_iff j a' p).mpr (hR.1 p hp),
    fun hp ↦ hR.2 p ((mem_retract_code_iff j a' p).mp hp).1
      ((mem_retract_code_iff j a' p).mp hp).2⟩

end BridgeAbsoluteness

end TopologyByExample.Forcing.Elementary
