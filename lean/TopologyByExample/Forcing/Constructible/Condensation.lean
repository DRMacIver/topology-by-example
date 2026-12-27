/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.StageOrder
public import TopologyByExample.Forcing.Model.Mostowski

/-!
# The condensation lemma

Limit levels above `ω` and the constructible universe satisfy the axiom of constructibility.
Conversely, a transitive set which satisfies it is a level `L_α`. Hence the collapse of an
elementary substructure of a level is a level.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Every limit stage `lStage lam` with `Ordinal.omega0 < lam` satisfies `SatisfiesAxLProp`. -/
theorem satisfiesAxLProp_lStage_limit {lam : Ordinal.{u}}
    (hW : Ordinal.omega0.{u} < lam) (hns : ∀ β, lam ≠ Order.succ β) :
    SatisfiesAxLProp { z : ZFSet.{u} | z ∈ lStage lam } := by
  have h0 : lam ≠ 0 := ne_of_gt (lt_trans Ordinal.omega0_pos hW)
  have hPair : ∀ x ∈ lStage lam, ∀ y ∈ lStage lam, ∃ u ∈ lStage lam, u = ({x, y} : ZFSet.{u}) := by
    intro x hx y hy
    obtain ⟨α, hα, hxα⟩ := (mem_lStage_limit h0 hns).mp hx
    obtain ⟨β, hβ, hyβ⟩ := (mem_lStage_limit h0 hns).mp hy
    let γ := max α β
    have hγ : γ < lam := max_lt hα hβ
    have hγs : Order.succ γ < lam := ordAddNat_lt_limit hγ hns 1
    exact ⟨{x, y}, lStage_mono (le_of_lt hγs)
      (upair_mem_lStage_succ (lStage_mono (le_max_left α β) hxα)
        (lStage_mono (le_max_right α β) hyβ)), rfl⟩
  have hUn : ∀ x ∈ lStage lam, ∃ u ∈ lStage lam, u = ZFSet.sUnion x := by
    intro x hx
    obtain ⟨α, hα, hxα⟩ := (mem_lStage_limit h0 hns).mp hx
    exact ⟨ZFSet.sUnion x, lStage_mono (le_of_lt (ordAddNat_lt_limit hα hns 1))
      (sUnion_mem_lStage_succ hxα), rfl⟩
  have hOm : ZFSet.omega.{u} ∈ lStage lam :=
    lStage_mono (le_of_lt (ordAddNat_lt_limit hW hns 1)) omega_mem_lStage_omega_succ
  have hC : codedFormulas.{u} ∈ lStage lam :=
    lStage_mono (le_of_lt (ordAddNat_lt_limit hW hns 2)) codedFormulas_mem_lStage
  have hD : formDepth.{u} ∈ lStage lam :=
    lStage_mono (le_of_lt (ordAddNat_lt_limit hW hns 2)) formDepth_mem_lStage
  have hO : formOrder.{u} ∈ lStage lam :=
    lStage_mono (le_of_lt (ordAddNat_lt_limit hW hns 3)) formOrder_mem_lStage
  have hT : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
    fun _ _ ha hb => isTransitive_lStage lam _ ha hb
  have hPair' : ∀ x ∈ lStage lam, ∀ y ∈ lStage lam, ({x, y} : ZFSet.{u}) ∈ lStage lam :=
    fun x hx y hy => by obtain ⟨u, hu, rfl⟩ := hPair x hx y hy; exact hu
  have hUn' : ∀ x ∈ lStage lam, ZFSet.sUnion x ∈ lStage lam :=
    fun x hx => by obtain ⟨u, hu, rfl⟩ := hUn x hx; exact hu
  have hIsC : IsCodedFormulas { z : ZFSet.{u} | z ∈ lStage lam } ZFSet.omega codedFormulas :=
    (isCodedFormulas_iff hT hOm hPair' hUn').mpr rfl
  have hStageOf : ∀ A ∈ lStage lam, ∃ γ < lam, Ordinal.omega0.{u} ≤ γ ∧
      A ∈ lStage (Order.succ γ) := fun A hA => by
    obtain ⟨α, hα, hAα⟩ := (mem_lStage_limit h0 hns).mp hA
    refine ⟨max α Ordinal.omega0, max_lt hα hW, le_max_right _ _,
      lStage_mono (le_trans (le_max_left _ _) (Order.le_succ _)) hAα⟩
  refine ⟨hPair, hUn, ZFSet.omega, hOm, rfl, codedFormulas, hC, hIsC,
    formDepth, hD, (isFormDepth_iff (D := formDepth.{u})).mpr rfl,
    formOrder, hO, (isFormOrder_iff (O := formOrder.{u})).mpr rfl,
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- `finSeqs A ∈ lStage lam`
    intro A hA
    obtain ⟨γ, hγ, hγW, hAγ⟩ := hStageOf A hA
    exact ⟨finSeqs A, lStage_mono (le_of_lt (ordAddNat_lt_limit hγ hns 4))
      (finSeqs_mem_lStage hγW hAγ), isFinSeqs_iff.mpr rfl⟩
  · -- `satRel A ∈ lStage lam`
    intro A hA F _ hFin
    obtain ⟨γ, hγ, hγW, hAγ⟩ := hStageOf A hA
    have hFeq : F = finSeqs A := isFinSeqs_iff.mp hFin
    subst hFeq
    exact ⟨satRel A, lStage_mono (le_of_lt (ordAddNat_lt_limit hγ hns 7))
      (satRel_mem_lStage hγW hAγ), isSatRel_iff.mpr rfl⟩
  · -- `defPowerset A ∈ lStage lam`
    intro A hA F _ S _ hFin hSat
    obtain ⟨γ, hγ, hγW, hAγ⟩ := hStageOf A hA
    have hFeq : F = finSeqs A := isFinSeqs_iff.mp hFin; subst hFeq
    have hSeq : S = satRel A := isSatRel_iff.mp hSat; subst hSeq
    exact ⟨defPowerset A, lStage_mono (le_of_lt (ordAddNat_lt_limit hγ hns 9))
      (defPowerset_mem_lStage hγW hAγ), isDefPowerset_iff.mpr rfl⟩
  · -- `defPowersetOrder A R ∈ lStage lam`
    intro A hA F _ S _ R hR D' _ hFin hSat hDef
    obtain ⟨γ₁, hγ₁, hγ₁W, hAγ⟩ := hStageOf A hA
    obtain ⟨γ₂, hγ₂, _, hRγ⟩ := hStageOf R hR
    let γ := max γ₁ γ₂
    have hγ : γ < lam := max_lt hγ₁ hγ₂
    have hγW : Ordinal.omega0.{u} ≤ γ := le_trans hγ₁W (le_max_left _ _)
    have hFeq : F = finSeqs A := isFinSeqs_iff.mp hFin; subst hFeq
    have hSeq : S = satRel A := isSatRel_iff.mp hSat; subst hSeq
    have hDeq : D' = defPowerset A := isDefPowerset_iff.mp hDef; subst hDeq
    exact ⟨defPowersetOrder A R, lStage_mono (le_of_lt (ordAddNat_lt_limit hγ hns 11))
      (defPowersetOrder_mem_lStage hγW
        (lStage_mono (Order.succ_le_succ (le_max_left _ _)) hAγ)
        (lStage_mono (Order.succ_le_succ (le_max_right _ _)) hRγ)),
      isDefPowersetOrder_iff.mpr rfl⟩
  · -- `lOrderSeq α ∈ lStage lam`
    intro α hα hOrd
    have hαlt : α.rank < lam := (rank_lStage lam) ▸ ZFSet.rank_lt_of_mem hα
    rw [← hOrd.toZFSet_rank_eq]
    refine ⟨lOrderSeq α.rank, lStage_mono
      (le_of_lt (ordAddNat_lt_limit (max_lt hαlt hW) hns 15)) (lOrderSeq_mem_lStage α.rank),
      isLOrderSeq_lOrderSeq fun β hβ => ?_⟩
    have hβlt : β < lam := lt_trans hβ hαlt
    let γ := max β Ordinal.omega0
    have hγ : γ < lam := max_lt hβlt hW
    have hA : lStage β ∈ lStage (Order.succ γ) :=
      lStage_mono (Order.succ_le_succ (le_max_left _ _)) (lStage_mem_lStage_succ β)
    exact ⟨lStage_mono (le_of_lt (ordAddNat_lt_limit hγ hns 4))
        (finSeqs_mem_lStage (le_max_right _ _) hA),
      lStage_mono (le_of_lt (ordAddNat_lt_limit hγ hns 7))
        (satRel_mem_lStage (le_max_right _ _) hA)⟩
  · -- `V = L` inside `lStage lam`
    intro x hx
    obtain ⟨β, hβ, hxβ⟩ := (mem_lStage_limit h0 hns).mp hx
    refine ⟨β.toZFSet, toZFSet_mem_lStage_of_lt hβ, lOrderSeq β,
      lStage_mono (le_of_lt (ordAddNat_lt_limit (max_lt hβ hW) hns 15)) (lOrderSeq_mem_lStage β),
      isLOrderSeq_lOrderSeq fun δ hδ => ?_,
      lStage β, lOrder β, (pair_mem_lOrderSeq le_rfl).mpr rfl, hxβ⟩
    let γ := max δ Ordinal.omega0
    have hγ : γ < lam := max_lt (lt_trans hδ hβ) hW
    have hA : lStage δ ∈ lStage (Order.succ γ) :=
      lStage_mono (Order.succ_le_succ (le_max_left _ _)) (lStage_mem_lStage_succ δ)
    exact ⟨lStage_mono (le_of_lt (ordAddNat_lt_limit hγ hns 4))
        (finSeqs_mem_lStage (le_max_right _ _) hA),
      lStage_mono (le_of_lt (ordAddNat_lt_limit hγ hns 7))
        (satRel_mem_lStage (le_max_right _ _) hA)⟩

theorem satisfies_axL_lStage_limit {lam : Ordinal.{u}}
    (hW : Ordinal.omega0.{u} < lam) (hns : ∀ β, lam ≠ Order.succ β) :
    Satisfies { z : ZFSet.{u} | z ∈ lStage lam } axL.{u} :=
  (satisfies_axL_iff (fun _ _ ha hb => isTransitive_lStage lam _ ha hb)
    (lStage_mono (le_of_lt hW) empty_mem_lStage_omega)).mpr
    (satisfiesAxLProp_lStage_limit hW hns)

/-- The full constructible class `constructibleClass` satisfies `SatisfiesAxLProp` and `axL`. -/
theorem satisfiesAxLProp_constructibleClass : SatisfiesAxLProp constructibleClass.{u} := by
  have hStageOf : ∀ A ∈ constructibleClass.{u}, ∃ γ : Ordinal.{u},
      Ordinal.omega0.{u} ≤ γ ∧ A ∈ lStage (Order.succ γ) := by
    rintro A ⟨α, hAα⟩
    exact ⟨max α Ordinal.omega0, le_max_right _ _,
      lStage_mono (le_trans (le_max_left _ _) (Order.le_succ _)) hAα⟩
  have hPair' : ∀ x ∈ constructibleClass.{u}, ∀ y ∈ constructibleClass.{u},
      ({x, y} : ZFSet.{u}) ∈ constructibleClass.{u} := fun x ⟨α, hx⟩ y ⟨β, hy⟩ =>
    ⟨Order.succ (max α β), upair_mem_lStage_succ
      (lStage_mono (le_max_left _ _) hx) (lStage_mono (le_max_right _ _) hy)⟩
  have hUn' : ∀ x ∈ constructibleClass.{u}, ZFSet.sUnion x ∈ constructibleClass.{u} :=
    fun x ⟨α, hx⟩ => ⟨Order.succ α, sUnion_mem_lStage_succ hx⟩
  have hOm : ZFSet.omega.{u} ∈ constructibleClass.{u} :=
    ⟨Order.succ Ordinal.omega0, omega_mem_lStage_omega_succ⟩
  refine ⟨fun x hx y hy => ⟨{x, y}, hPair' x hx y hy, rfl⟩,
    fun x hx => ⟨ZFSet.sUnion x, hUn' x hx, rfl⟩,
    ZFSet.omega, hOm, rfl,
    codedFormulas, ⟨ordAddNat Ordinal.omega0 2, codedFormulas_mem_lStage⟩,
    (isCodedFormulas_iff isTransitiveClass_constructibleClass hOm hPair' hUn').mpr rfl,
    formDepth, ⟨ordAddNat Ordinal.omega0 2, formDepth_mem_lStage⟩,
    (isFormDepth_iff (D := formDepth.{u})).mpr rfl,
    formOrder, ⟨ordAddNat Ordinal.omega0 3, formOrder_mem_lStage⟩,
    (isFormOrder_iff (O := formOrder.{u})).mpr rfl,
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro A hA
    obtain ⟨γ, hγW, hAγ⟩ := hStageOf A hA
    exact ⟨finSeqs A, ⟨_, finSeqs_mem_lStage hγW hAγ⟩, isFinSeqs_iff.mpr rfl⟩
  · intro A hA F _ hFin
    obtain ⟨γ, hγW, hAγ⟩ := hStageOf A hA
    have hFeq := isFinSeqs_iff.mp hFin; subst hFeq
    exact ⟨satRel A, ⟨_, satRel_mem_lStage hγW hAγ⟩, isSatRel_iff.mpr rfl⟩
  · intro A hA F _ S _ hFin hSat
    obtain ⟨γ, hγW, hAγ⟩ := hStageOf A hA
    have hFeq := isFinSeqs_iff.mp hFin; subst hFeq
    have hSeq := isSatRel_iff.mp hSat; subst hSeq
    exact ⟨defPowerset A, ⟨_, defPowerset_mem_lStage hγW hAγ⟩, isDefPowerset_iff.mpr rfl⟩
  · intro A hA F _ S _ R hR D' _ hFin hSat hDef
    obtain ⟨γ₁, hγ₁W, hAγ⟩ := hStageOf A hA
    obtain ⟨γ₂, _, hRγ⟩ := hStageOf R hR
    have hFeq := isFinSeqs_iff.mp hFin; subst hFeq
    have hSeq := isSatRel_iff.mp hSat; subst hSeq
    have hDeq := isDefPowerset_iff.mp hDef; subst hDeq
    exact ⟨defPowersetOrder A R, ⟨_, defPowersetOrder_mem_lStage (le_trans hγ₁W (le_max_left _ _))
      (lStage_mono (Order.succ_le_succ (le_max_left _ _)) hAγ)
      (lStage_mono (Order.succ_le_succ (le_max_right _ _)) hRγ)⟩,
      isDefPowersetOrder_iff.mpr rfl⟩
  · intro α _ hOrd
    rw [← hOrd.toZFSet_rank_eq]
    refine ⟨lOrderSeq α.rank, ⟨_, lOrderSeq_mem_lStage α.rank⟩,
      isLOrderSeq_lOrderSeq fun β _ => ?_⟩
    have hA : lStage β ∈ lStage (Order.succ (max β Ordinal.omega0)) :=
      lStage_mono (Order.succ_le_succ (le_max_left _ _)) (lStage_mem_lStage_succ β)
    exact ⟨⟨_, finSeqs_mem_lStage (le_max_right _ _) hA⟩,
      ⟨_, satRel_mem_lStage (le_max_right _ _) hA⟩⟩
  · rintro x ⟨β, hxβ⟩
    refine ⟨β.toZFSet, ⟨Order.succ β, toZFSet_mem_lStage_succ β⟩,
      lOrderSeq β, ⟨_, lOrderSeq_mem_lStage β⟩, isLOrderSeq_lOrderSeq fun δ _ => ?_,
      lStage β, lOrder β, (pair_mem_lOrderSeq le_rfl).mpr rfl, hxβ⟩
    have hA : lStage δ ∈ lStage (Order.succ (max δ Ordinal.omega0)) :=
      lStage_mono (Order.succ_le_succ (le_max_left _ _)) (lStage_mem_lStage_succ δ)
    exact ⟨⟨_, finSeqs_mem_lStage (le_max_right _ _) hA⟩,
      ⟨_, satRel_mem_lStage (le_max_right _ _) hA⟩⟩

theorem satisfies_axL_constructibleClass : Satisfies constructibleClass.{u} axL.{u} :=
  (satisfies_axL_iff isTransitiveClass_constructibleClass
    ⟨1, by simpa [Order.succ_eq_add_one] using empty_mem_lStage_succ (0 : Ordinal.{u})⟩).mpr
    satisfiesAxLProp_constructibleClass

/-- **Class Condensation Lemma**: any transitive class `T` satisfying `SatisfiesAxLProp T`
contains `ω`, `codedFormulas`, `formDepth`, `formOrder`, contains `lStage α`, `lOrder α`, and
`lOrderSeq α` for every ordinal `α` with `α.toZFSet ∈ T`, and equals
`⋃ { lStage α | α.toZFSet ∈ T }`. -/
theorem condensation_class {T : Set ZFSet.{u}} (hT : IsTransitiveClass T)
    (hAx : SatisfiesAxLProp T) :
    ZFSet.omega.{u} ∈ T ∧ codedFormulas.{u} ∈ T ∧ formDepth.{u} ∈ T ∧ formOrder.{u} ∈ T ∧
    (∀ α : Ordinal.{u}, α.toZFSet ∈ T →
      lOrderSeq α ∈ T ∧ lStage α ∈ T ∧ lOrder α ∈ T) ∧
    (∀ x : ZFSet.{u}, x ∈ T ↔ ∃ α : Ordinal.{u}, α.toZFSet ∈ T ∧ x ∈ lStage α) := by
  obtain ⟨hPair, hUn, w, hwT, rfl, C, hCT, hIsC, D, hDT, hIsD, O, hOT, hIsO,
    _, _, _, _, hSeqEx, hVeqL⟩ := hAx
  have hPair' : ∀ a ∈ T, ∀ b ∈ T, ({a, b} : ZFSet.{u}) ∈ T := fun a ha b hb => by
    obtain ⟨u, hu, rfl⟩ := hPair a ha b hb; exact hu
  have hUn' : ∀ a ∈ T, ZFSet.sUnion a ∈ T := fun a ha => by
    obtain ⟨u, hu, rfl⟩ := hUn a ha; exact hu
  have hCEq : C = codedFormulas.{u} := (isCodedFormulas_iff hT hwT hPair' hUn').mp hIsC
  subst hCEq
  have hDEq : D = formDepth.{u} := isFormDepth_iff.mp hIsD
  subst hDEq
  have hOEq : O = formOrder.{u} := isFormOrder_iff.mp hIsO
  subst hOEq
  have hOrdIn : ∀ α : Ordinal.{u}, α.toZFSet ∈ T →
      lOrderSeq α ∈ T ∧ lStage α ∈ T ∧ lOrder α ∈ T := fun α hαT => by
    obtain ⟨L, hLT, hIsL⟩ := hSeqEx α.toZFSet hαT (ZFSet.isOrdinal_toZFSet α)
    have hLeq : L = lOrderSeq α := isLOrderSeq_eq hIsL
    subst hLeq
    have hEntryT : ZFSet.pair α.toZFSet (ZFSet.pair (lStage α) (lOrder α)) ∈ T :=
      hT hLT ((pair_mem_lOrderSeq le_rfl).mpr rfl)
    have hPairT : ZFSet.pair (lStage α) (lOrder α) ∈ T :=
      hT (hT hEntryT (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    have hStageT : lStage α ∈ T :=
      hT (hT hPairT (ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl)
    have hOrderT : lOrder α ∈ T :=
      hT (hT hPairT (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    exact ⟨hLT, hStageT, hOrderT⟩
  refine ⟨hwT, hCT, hDT, hOT, hOrdIn, fun x => ⟨?_, ?_⟩⟩
  · intro hxT
    obtain ⟨α, hαT, L, _, hIsL, X, Y, hXY, hxX⟩ := hVeqL x hxT
    have hOrd := hIsL.1
    rw [← hOrd.toZFSet_rank_eq] at hαT hIsL hXY
    have hLeq := isLOrderSeq_eq hIsL
    subst hLeq
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq le_rfl).mp hXY)
    exact ⟨α.rank, hαT, hxX⟩
  · rintro ⟨α, hαT, hxα⟩
    exact hT (hOrdIn α hαT).2.1 hxα

/-- **Gödel's Condensation Lemma (for sets)**: every nonempty transitive set `M` satisfying `axL`
equals `lStage lam` for some limit ordinal `lam > Ordinal.omega0`. -/
theorem condensation_set {M : ZFSet.{u}} (hTrans : ZFSet.IsTransitive M)
    (h0 : (∅ : ZFSet.{u}) ∈ M) (hAx : Satisfies { z : ZFSet.{u} | z ∈ M } axL.{u}) :
    ∃ lam : Ordinal.{u}, Order.IsSuccLimit lam ∧ Ordinal.omega0.{u} < lam ∧ M = lStage lam := by
  have hT : IsTransitiveClass { z : ZFSet.{u} | z ∈ M } := fun _ _ ha hb => hTrans _ ha hb
  have hProp : SatisfiesAxLProp { z : ZFSet.{u} | z ∈ M } :=
    (satisfies_axL_iff hT h0).mp hAx
  obtain ⟨hOm, _, _, _, _, hMem⟩ := condensation_class hT hProp
  let ords := ZFSet.sep ZFSet.IsOrdinal M
  let lam := ords.rank
  have hOrdIff : ∀ α : Ordinal.{u}, α < lam ↔ α.toZFSet ∈ M := by
    intro α
    constructor
    · intro hlt
      by_contra hnot
      have hle : lam ≤ α := by
        rw [ZFSet.rank_le_iff]
        intro y hy
        obtain ⟨hyM, hyOrd⟩ := ZFSet.mem_sep.mp hy
        by_contra hge
        have hαle : α ≤ y.rank := le_of_not_gt hge
        rcases lt_or_eq_of_le hαle with hαlt | rfl
        · exact hnot (hTrans y hyM (hyOrd.toZFSet_rank_eq ▸
            Ordinal.toZFSet_mem_toZFSet_iff.mpr hαlt))
        · exact hnot (hyOrd.toZFSet_rank_eq.symm ▸ hyM)
      exact not_lt_of_ge hle hlt
    · intro hαM
      have hmem : α.toZFSet ∈ ords := ZFSet.mem_sep.mpr ⟨hαM, ZFSet.isOrdinal_toZFSet α⟩
      simpa only [gt_iff_lt, Ordinal.rank_toZFSet] using ZFSet.rank_lt_of_mem hmem
  have hOmLt : Ordinal.omega0.{u} < lam :=
    (hOrdIff Ordinal.omega0).mpr (omega0_toZFSet_eq_omega.symm ▸ hOm)
  have hSuccClosed : ∀ α < lam, Order.succ α < lam := fun α hα => by
    have hαM : α.toZFSet ∈ M := (hOrdIff α).mp hα
    have hPair : ∀ a ∈ M, ∀ b ∈ M, ({a, b} : ZFSet.{u}) ∈ M := fun a ha b hb => by
      obtain ⟨u, hu, rfl⟩ := hProp.1 a ha b hb; exact hu
    have hUn : ∀ a ∈ M, ZFSet.sUnion a ∈ M := fun a ha => by
      obtain ⟨u, hu, rfl⟩ := hProp.2.1 a ha; exact hu
    have hInsM : insert α.toZFSet α.toZFSet ∈ M :=
      insert_mem_of_closed hPair hUn hαM hαM
    exact (hOrdIff (Order.succ α)).mpr (toZFSet_succ α ▸ hInsM)
  have h0lam : lam ≠ 0 := ne_of_gt (lt_trans Ordinal.omega0_pos hOmLt)
  have hns : ∀ β, lam ≠ Order.succ β := fun β h =>
    lt_irrefl lam (h ▸ hSuccClosed β (h ▸ Order.lt_succ β))
  have hLim : Order.IsSuccLimit lam :=
    ⟨not_isMin_iff.mpr ⟨0, lt_trans Ordinal.omega0_pos hOmLt⟩,
      fun β hcov => hcov.2 (Order.lt_succ β) (hSuccClosed β hcov.lt)⟩
  refine ⟨lam, hLim, hOmLt, ?_⟩
  ext x
  rw [show (x ∈ M) ↔ x ∈ { z : ZFSet.{u} | z ∈ M } from Iff.rfl, hMem x,
    mem_lStage_limit h0lam hns]
  exact exists_congr fun α => and_congr_left fun _ => (hOrdIff α).symm

/-- **Mostowski Condensation Lemma**: if `S : Set ZFSet` is a small extensional set (i.e. bounded
in a `ZFSet` `B`) with `S.Nonempty` and `Satisfies S axL`, then its Mostowski collapse image
equals `{ z | z ∈ lStage lam }` for a limit ordinal `lam > Ordinal.omega0`. -/
theorem condensation_mostowski {S : Set ZFSet.{u}} {B : ZFSet.{u}} (hSB : ∀ x ∈ S, x ∈ B)
    (hExt : IsExtensionalIn S) (hne : S.Nonempty) (hAx : Satisfies S axL.{u}) :
    ∃ lam : Ordinal.{u}, Order.IsSuccLimit lam ∧ Ordinal.omega0.{u} < lam ∧
      mostowskiCollapse S '' S = { z : ZFSet.{u} | z ∈ lStage lam } := by
  classical
  let SB : ZFSet.{u} := ZFSet.sep (fun x => x ∈ S) B
  let Mset : ZFSet.{u} := ZFSet.range (fun x : SB => mostowskiCollapse S x.val)
  have hMset : ∀ z, z ∈ Mset ↔ z ∈ mostowskiCollapse S '' S := fun z => by
    simp only [Mset, SB, ZFSet.mem_range, Subtype.exists, ZFSet.mem_sep, Set.mem_image]
    constructor
    · rintro ⟨x, ⟨_, hxS⟩, rfl⟩; exact ⟨x, hxS, rfl⟩
    · rintro ⟨x, hxS, rfl⟩; exact ⟨x, ⟨hSB x hxS, hxS⟩, rfl⟩
  have hTrans : ZFSet.IsTransitive Mset := fun x hx y hyx =>
    (hMset y).mpr (isTransitiveClass_mostowskiCollapse_image S ((hMset x).mp hx) hyx)
  have h0M : (∅ : ZFSet.{u}) ∈ Mset := by
    obtain ⟨x₀, hx₀⟩ := hne
    have hMne : { z : ZFSet.{u} | z ∈ Mset }.Nonempty :=
      ⟨mostowskiCollapse S x₀, (hMset _).mpr ⟨x₀, hx₀, rfl⟩⟩
    let m := ZFSet.mem_wf.min { z : ZFSet.{u} | z ∈ Mset } hMne
    have hmM : m ∈ Mset := ZFSet.mem_wf.min_mem { z : ZFSet.{u} | z ∈ Mset } hMne
    have hm0 : m = ∅ := by
      ext z; simp only [ZFSet.notMem_empty, iff_false]
      intro hzm
      exact ZFSet.mem_wf.not_lt_min { z : ZFSet.{u} | z ∈ Mset } (hTrans m hmM hzm) hzm
    exact hm0 ▸ hmM
  have hSatM : Satisfies { z : ZFSet.{u} | z ∈ Mset } axL.{u} := by
    have hEqSet : ({ z : ZFSet.{u} | z ∈ Mset } : Set ZFSet.{u}) = mostowskiCollapse S '' S :=
      Set.ext hMset
    rw [hEqSet]
    obtain ⟨x₀, hx₀⟩ := hne
    rw [← realize_of_isSentence isSentence_axL (fun _ => mostowskiCollapse S x₀)]
    rw [← realize_of_isSentence isSentence_axL (fun _ => x₀)] at hAx
    exact (realize_mostowskiCollapse_image hExt axL (fun _ => x₀) (fun _ => hx₀)).mpr hAx
  obtain ⟨lam, hLim, hOm, hEq⟩ := condensation_set hTrans h0M hSatM
  refine ⟨lam, hLim, hOm, Set.ext fun z => ?_⟩
  rw [← hMset, hEq]; rfl

end TopologyByExample.Forcing
