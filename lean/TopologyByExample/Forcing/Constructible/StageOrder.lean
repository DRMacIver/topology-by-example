/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.AxL
public import TopologyByExample.Forcing.Constructible.StageSatisfaction

/-!
# The sequence of levels in the constructible hierarchy

The definable power set and its order appear finitely many steps after their set. Therefore the
sequence of all levels and orders up to `α` belongs to every limit level above `α`, and it is the
only set there which satisfies its defining formula.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- If `Ordinal.omega0 ≤ γ` and `A ∈ lStage (Order.succ γ)`, then
`defPowerset A ∈ lStage (γ + 9)`. -/
theorem defPowerset_mem_lStage {γ : Ordinal.{u}} (hγ : Ordinal.omega0.{u} ≤ γ) {A : ZFSet.{u}}
    (hA : A ∈ lStage (Order.succ γ)) :
    defPowerset A ∈ lStage (ordAddNat γ 9) := by
  have hF : finSeqs A ∈ lStage (ordAddNat γ 4) := finSeqs_mem_lStage hγ hA
  have hS : satRel A ∈ lStage (ordAddNat γ 7) := satRel_mem_lStage hγ hA
  have hSub8 : defPowerset A ⊆ lStage (ordAddNat γ 8) := by
    intro X hX
    obtain ⟨hXA, φ, s, hsF, hspec⟩ := mem_defPowerset.mp hX
    have hXsub7 : X ⊆ lStage (ordAddNat γ 7) := fun z hz =>
      isTransitive_lStage _ _ (lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 7)) hA) (hXA hz)
    have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ∈ ρ 1 ∧ ∃ s' ∈ ρ 2, IsConsFinSeq (ρ 4) (ρ 1) (ρ 0) (ρ 6) s' ∧
          ZFSet.pair (ρ 5) s' ∈ ρ 3) :=
      (PureDelta0.mem 0 1).and (PureDelta0.bex 2
        ((pureDelta0_isConsFinSeq 5 2 1 7 0).and (PureDelta0.pair_mem 6 0 4)))
    have hXeq : X = ZFSet.sep (fun z => z ∈ A ∧
        ∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A z s s' ∧
          ZFSet.pair (codeFormula.{u} φ) s' ∈ satRel A) (lStage (ordAddNat γ 7)) := by
      ext z; rw [ZFSet.mem_sep]
      obtain ⟨n, hnw, hsFunc⟩ := mem_finSeqs.mp hsF
      constructor
      · intro hzX
        have hzA := hXA hzX
        refine ⟨hXsub7 hzX, hzA, consFinSeq z s, consFinSeq_mem_finSeqs hzA hsF,
          consFinSeq_isConsFinSeq hzA hnw hsFunc,
          (pair_mem_satRel (consFinSeq_mem_finSeqs hzA hsF)).mpr ?_⟩
        rw [envOfFinSeq_consFinSeq hzA hnw hsFunc]
        exact (hspec z hzA).mp hzX
      · rintro ⟨_, hzA, s', hs'F, hcons, hsat⟩
        have hs'Eq := isConsFinSeq_unique hcons
        have hReal := (pair_mem_satRel hs'F).mp hsat
        rw [hs'Eq, envOfFinSeq_consFinSeq hzA hnw hsFunc] at hReal
        exact (hspec z hzA).mpr hReal
    rw [hXeq]
    exact sep_mem_lStage_succ_of_pureDelta0 hP
      [A, finSeqs A, satRel A, ZFSet.omega, codeFormula φ, s]
      (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
          rcases hp with rfl | rfl | rfl | rfl | rfl | rfl
          · exact lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 7)) hA
          · exact lStage_mono (ordAddNat_le_of_le (by omega : 4 ≤ 7)) hF
          · exact hS
          · exact lStage_mono
              (le_trans (Order.succ_le_succ hγ) (ordAddNat_le_of_le (by omega : 1 ≤ 7)))
              omega_mem_lStage_omega_succ
          · exact lStage_mono (le_trans hγ (ordAddNat_le_of_le (by omega : 0 ≤ 7)))
              (codeFormula_mem_lStage_omega φ)
          · exact isTransitive_lStage _ _
              (lStage_mono (ordAddNat_le_of_le (by omega : 4 ≤ 7)) hF) hsF)
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c ∈ ρ 4, ∃ s ∈ ρ 2, DefinesIn (ρ 5) (ρ 1) (ρ 2) (ρ 3) (ρ 0) c s) :=
    PureDelta0.bex 4 (PureDelta0.bex 3 (pureDelta0_definesIn 7 3 4 5 2 1 0))
  have hEq : defPowerset A =
      ZFSet.sep (fun X => ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
        DefinesIn ZFSet.omega A (finSeqs A) (satRel A) X c s) (lStage (ordAddNat γ 8)) := by
    have hFull := (isDefPowerset_iff (A := A) (D := defPowerset A)).mpr rfl
    ext X; rw [ZFSet.mem_sep]
    constructor
    · intro hX
      exact ⟨hSub8 hX, hFull.1 X hX⟩
    · rintro ⟨_, c, hc, s, hs, hdef⟩
      obtain ⟨Y, hYD, hYdef⟩ := hFull.2 c hc s hs
      have hXY : X = Y := by
        ext z
        by_cases hzA : z ∈ A
        · rw [hdef.2 z hzA, hYdef.2 z hzA]
        · exact ⟨fun h => (hzA (hdef.1 h)).elim, fun h => (hzA (hYdef.1 h)).elim⟩
      exact hXY ▸ hYD
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureDelta0 hP
    [A, finSeqs A, satRel A, codedFormulas, ZFSet.omega]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl | rfl | rfl
        · exact lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 8)) hA
        · exact lStage_mono (ordAddNat_le_of_le (by omega : 4 ≤ 8)) hF
        · exact lStage_mono (ordAddNat_le_of_le (by omega : 7 ≤ 8)) hS
        · exact lStage_mono
            (le_trans (Order.succ_le_succ (Order.succ_le_succ hγ))
              (ordAddNat_le_of_le (by omega : 2 ≤ 8)))
            codedFormulas_mem_lStage
        · exact lStage_mono
            (le_trans (Order.succ_le_succ hγ) (ordAddNat_le_of_le (by omega : 1 ≤ 8)))
            omega_mem_lStage_omega_succ)

/-- General stage bound for `defPowersetOrder A R`: if `Ordinal.omega0 ≤ γ`,
`A ∈ lStage (Order.succ γ)`, `defPowerset A ∈ lStage δ`, `R ∈ lStage δ`, and `ordAddNat γ 7 ≤ δ`
with `∀ X ∈ defPowerset A, ∀ Y ∈ defPowerset A, ZFSet.pair X Y ∈ lStage δ`, then
`defPowersetOrder A R ∈ lStage (Order.succ δ)`. -/
theorem defPowersetOrder_mem_lStage_succ {γ δ : Ordinal.{u}} (hγ : Ordinal.omega0.{u} ≤ γ)
    (hγδ : ordAddNat γ 7 ≤ δ) {A R : ZFSet.{u}}
    (hA : A ∈ lStage (Order.succ γ)) (hD : defPowerset A ∈ lStage δ) (hR : R ∈ lStage δ)
    (hPairs : ∀ X ∈ defPowerset A, ∀ Y ∈ defPowerset A, ZFSet.pair X Y ∈ lStage δ) :
    defPowersetOrder A R ∈ lStage (Order.succ δ) := by
  have hF : finSeqs A ∈ lStage (ordAddNat γ 4) := finSeqs_mem_lStage hγ hA
  have hS : satRel A ∈ lStage (ordAddNat γ 7) := satRel_mem_lStage hγ hA
  -- Outer params: `0=p, 1=A, 2=F, 3=S, 4=C, 5=w, 6=O, 7=D, 8=R`.
  -- Inside `bex_pair 0`: `0=Y, 1=X, 2=p, 3=A, 4=F, 5=S, 6=C, 7=w, 8=O, 9=D, 10=R`.
  have hOld : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 1 ∈ ρ 3 ∧ ρ 0 ∈ ρ 3 ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 10) :=
    (PureDelta0.mem 1 3).and ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 1 0 10))
  have hCross : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 1 ∈ ρ 3 ∧ ρ 0 ∉ ρ 3) :=
    (PureDelta0.mem 1 3).and (PureDelta0.mem 0 3).not
  have hNew : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 1 ∉ ρ 3 ∧ ρ 0 ∉ ρ 3 ∧
        ∃ c₁ ∈ ρ 6, ∃ s₁ ∈ ρ 4, ∃ c₂ ∈ ρ 6, ∃ s₂ ∈ ρ 4,
          IsLeastDef (ρ 7) (ρ 3) (ρ 4) (ρ 6) (ρ 5) (ρ 8) (ρ 10) (ρ 1) c₁ s₁ ∧
          IsLeastDef (ρ 7) (ρ 3) (ρ 4) (ρ 6) (ρ 5) (ρ 8) (ρ 10) (ρ 0) c₂ s₂ ∧
          CodePairLt (ρ 7) (ρ 3) (ρ 8) (ρ 10) c₁ s₁ c₂ s₂) :=
    (PureDelta0.mem 1 3).not.and ((PureDelta0.mem 0 3).not.and
      (PureDelta0.bex 6 (PureDelta0.bex 5 (PureDelta0.bex 8 (PureDelta0.bex 7
        ((pureDelta0_isLeastDef 11 7 8 10 9 12 14 5 3 2).and
          ((pureDelta0_isLeastDef 11 7 8 10 9 12 14 4 1 0).and
            (pureDelta0_codePairLt 11 7 12 14 3 2 1 0))))))))
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ X Y, ρ 0 = ZFSet.pair X Y ∧ X ∈ ρ 7 ∧ Y ∈ ρ 7 ∧
        ((X ∈ ρ 1 ∧ Y ∈ ρ 1 ∧ ZFSet.pair X Y ∈ ρ 8) ∨
         (X ∈ ρ 1 ∧ Y ∉ ρ 1) ∨
         (X ∉ ρ 1 ∧ Y ∉ ρ 1 ∧
          ∃ c₁ ∈ ρ 4, ∃ s₁ ∈ ρ 2, ∃ c₂ ∈ ρ 4, ∃ s₂ ∈ ρ 2,
            IsLeastDef (ρ 5) (ρ 1) (ρ 2) (ρ 4) (ρ 3) (ρ 6) (ρ 8) X c₁ s₁ ∧
            IsLeastDef (ρ 5) (ρ 1) (ρ 2) (ρ 4) (ρ 3) (ρ 6) (ρ 8) Y c₂ s₂ ∧
            CodePairLt (ρ 5) (ρ 1) (ρ 6) (ρ 8) c₁ s₁ c₂ s₂))) :=
    PureDelta0.bex_pair 0
      ((PureDelta0.mem 1 9).and ((PureDelta0.mem 0 9).and (hOld.or (hCross.or hNew))))
  have hEq : defPowersetOrder A R =
      ZFSet.sep (fun p => ∃ X Y, p = ZFSet.pair X Y ∧ X ∈ defPowerset A ∧ Y ∈ defPowerset A ∧
        ((X ∈ A ∧ Y ∈ A ∧ ZFSet.pair X Y ∈ R) ∨
         (X ∈ A ∧ Y ∉ A) ∨
         (X ∉ A ∧ Y ∉ A ∧
          ∃ c₁ ∈ codedFormulas.{u}, ∃ s₁ ∈ finSeqs A,
          ∃ c₂ ∈ codedFormulas.{u}, ∃ s₂ ∈ finSeqs A,
            IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R X c₁ s₁ ∧
            IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R Y c₂ s₂ ∧
            CodePairLt ZFSet.omega A formOrder R c₁ s₁ c₂ s₂))) (lStage δ) := by
    have hFull := (isDefPowersetOrder_iff (A := A) (R := R) (R' := defPowersetOrder A R)).mpr rfl
    ext p; rw [ZFSet.mem_sep]
    constructor
    · intro hp
      obtain ⟨X, hX, Y, hY, rfl⟩ := hFull.1 p hp
      exact ⟨hPairs X hX Y hY, X, Y, rfl, hX, hY, (hFull.2 X hX Y hY).mp hp⟩
    · rintro ⟨_, X, Y, rfl, hX, hY, h⟩
      exact (hFull.2 X hX Y hY).mpr h
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureDelta0 hP
    [A, finSeqs A, satRel A, codedFormulas, ZFSet.omega, formOrder, defPowerset A, R]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact lStage_mono (le_trans (ordAddNat_le_of_le (by omega : 1 ≤ 7)) hγδ) hA
        · exact lStage_mono (le_trans (ordAddNat_le_of_le (by omega : 4 ≤ 7)) hγδ) hF
        · exact lStage_mono hγδ hS
        · exact lStage_mono
            (le_trans (le_trans (Order.succ_le_succ (Order.succ_le_succ hγ))
              (ordAddNat_le_of_le (by omega : 2 ≤ 7))) hγδ)
            codedFormulas_mem_lStage
        · exact lStage_mono
            (le_trans (le_trans (Order.succ_le_succ hγ)
              (ordAddNat_le_of_le (by omega : 1 ≤ 7))) hγδ)
            omega_mem_lStage_omega_succ
        · exact lStage_mono
            (le_trans (le_trans (Order.succ_le_succ (Order.succ_le_succ (Order.succ_le_succ hγ)))
              (ordAddNat_le_of_le (by omega : 3 ≤ 7))) hγδ)
            formOrder_mem_lStage
        · exact hD
        · exact hR)

/-- Corollary for arbitrary `A, R ∈ lStage (Order.succ γ)`:
`defPowersetOrder A R ∈ lStage (γ + 11)`. -/
theorem defPowersetOrder_mem_lStage {γ : Ordinal.{u}} (hγ : Ordinal.omega0.{u} ≤ γ)
    {A R : ZFSet.{u}} (hA : A ∈ lStage (Order.succ γ)) (hR : R ∈ lStage (Order.succ γ)) :
    defPowersetOrder A R ∈ lStage (ordAddNat γ 11) :=
  defPowersetOrder_mem_lStage_succ hγ (ordAddNat_le_of_le (by omega : 7 ≤ 10)) hA
    (lStage_mono (Order.le_succ _) (defPowerset_mem_lStage hγ hA))
    (lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 10)) hR)
    fun X hX Y hY => pair_mem_lStage_add_two
      ((mem_defPowerset.mp (lStage_succ (ordAddNat γ 8) ▸ defPowerset_mem_lStage hγ hA)).1 hX)
      ((mem_defPowerset.mp (lStage_succ (ordAddNat γ 8) ▸ defPowerset_mem_lStage hγ hA)).1 hY)

/-! ### Uniqueness and Stage Membership of `lOrderSeq` -/

/-- Any set `L` satisfying `IsLOrderSeq T ZFSet.omega codedFormulas formOrder α.toZFSet L`
(for ANY class `T`) must equal `lOrderSeq α`. -/
theorem isLOrderSeq_eq {T : Set ZFSet.{u}} {α : Ordinal.{u}} {L : ZFSet.{u}}
    (hL : IsLOrderSeq T ZFSet.omega codedFormulas formOrder α.toZFSet L) :
    L = lOrderSeq α := by
  obtain ⟨_, hFunc, hPairVal, hBase, hSucc, hLim⟩ := hL
  have hAt : ∀ β ≤ α, ZFSet.pair β.toZFSet (ZFSet.pair (lStage β) (lOrder β)) ∈ L := by
    intro β
    refine WellFounded.induction
      (C := fun β : Ordinal.{u} => β ≤ α →
        ZFSet.pair β.toZFSet (ZFSet.pair (lStage β) (lOrder β)) ∈ L)
      (wellFounded_lt (α := Ordinal.{u})) β fun β ih hβα => ?_
    have hβMem : β.toZFSet ∈ insert α.toZFSet α.toZFSet := by
      rcases lt_or_eq_of_le hβα with hlt | rfl
      · exact ZFSet.mem_insert_of_mem _ (Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt)
      · exact ZFSet.mem_insert _ _
    obtain ⟨P, hP, _⟩ := hFunc.2 β.toZFSet hβMem
    obtain ⟨β', X, Y, hp⟩ := hPairVal _ hP
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    by_cases h0 : β = 0
    · subst h0
      have h0eq : (0 : Ordinal.{u}).toZFSet = ∅ := by simp only [Ordinal.toZFSet_zero]
      rw [h0eq, lStage_zero, lOrder_zero]
      exact hBase
    · by_cases hS : ∃ γ, β = Order.succ γ
      · obtain ⟨γ, rfl⟩ := hS
        have hγlt : γ < Order.succ γ := Order.lt_succ γ
        have hγle : γ ≤ α := le_trans (Order.le_succ γ) hβα
        have hγMemα : γ.toZFSet ∈ α.toZFSet :=
          Ordinal.toZFSet_mem_toZFSet_iff.mpr (lt_of_lt_of_le hγlt hβα)
        have hPrev := ih γ hγlt hγle
        obtain ⟨F, _, S, _, hFin, hSat, hDef, hDefO⟩ :=
          hSucc _ hγMemα _ _ hPrev X Y (toZFSet_succ γ ▸ hP)
        have hFeq : F = finSeqs (lStage γ) := isFinSeqs_iff.mp hFin
        subst hFeq
        have hSeq : S = satRel (lStage γ) := isSatRel_iff.mp hSat
        subst hSeq
        have hXeq : X = defPowerset (lStage γ) := isDefPowerset_iff.mp hDef
        subst hXeq
        have hYeq : Y = defPowersetOrder (lStage γ) (lOrder γ) := isDefPowersetOrder_iff.mp hDefO
        subst hYeq
        rwa [lStage_succ, lOrder_succ]
      · have hns : ∀ γ, β ≠ Order.succ γ := fun γ h => hS ⟨γ, h⟩
        have hLimOrd : IsLimitOrdinal β.toZFSet := by
          refine ⟨ZFSet.isOrdinal_toZFSet β, fun h => h0 (by
              have := congrArg ZFSet.rank h; rwa [toZFSet_rank_self, ZFSet.rank_empty] at this),
            fun δ hδ => ?_⟩
          have hOrd := (ZFSet.isOrdinal_toZFSet β).mem hδ
          have hlt : δ.rank < β := (toZFSet_rank_self β) ▸ ZFSet.rank_lt_of_mem hδ
          have hSuccLt : Order.succ δ.rank < β := by
            rcases lt_or_eq_of_le (Order.succ_le_of_lt hlt) with hlt' | heq
            · exact hlt'
            · exact (hns _ heq.symm).elim
          rw [← hOrd.toZFSet_rank_eq, ← toZFSet_succ]
          exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hSuccLt
        obtain ⟨hX1, hX2, hY1, hY2⟩ := hLim _ hβMem hLimOrd X Y hP
        have hXeq : X = lStage β := by
          ext z; rw [mem_lStage_limit h0 hns]
          constructor
          · intro hz
            obtain ⟨δ, hδ, X', Y', hXY', hzX'⟩ := hX1 z hz
            have hOrd := (ZFSet.isOrdinal_toZFSet β).mem hδ
            have hlt : δ.rank < β := (toZFSet_rank_self β) ▸ ZFSet.rank_lt_of_mem hδ
            have hIH := ih δ.rank hlt (le_trans (le_of_lt hlt) hβα)
            rw [hOrd.toZFSet_rank_eq] at hIH
            have hEqP := (isFunction_of_isFunc hFunc).2 _ _ _ hXY' hIH
            obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEqP
            exact ⟨δ.rank, hlt, hzX'⟩
          · rintro ⟨γ, hγβ, hz⟩
            exact hX2 γ.toZFSet (Ordinal.toZFSet_mem_toZFSet_iff.mpr hγβ) _ _
              (ih γ hγβ (le_trans (le_of_lt hγβ) hβα)) hz
        have hYeq : Y = lOrder β := by
          ext z; rw [mem_lOrder_limit h0 hns]
          constructor
          · intro hz
            obtain ⟨δ, hδ, X', Y', hXY', hzY'⟩ := hY1 z hz
            have hOrd := (ZFSet.isOrdinal_toZFSet β).mem hδ
            have hlt : δ.rank < β := (toZFSet_rank_self β) ▸ ZFSet.rank_lt_of_mem hδ
            have hIH := ih δ.rank hlt (le_trans (le_of_lt hlt) hβα)
            rw [hOrd.toZFSet_rank_eq] at hIH
            have hEqP := (isFunction_of_isFunc hFunc).2 _ _ _ hXY' hIH
            obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEqP
            exact ⟨δ.rank, hlt, hzY'⟩
          · rintro ⟨γ, hγβ, hz⟩
            exact hY2 γ.toZFSet (Ordinal.toZFSet_mem_toZFSet_iff.mpr hγβ) _ _
              (ih γ hγβ (le_trans (le_of_lt hγβ) hβα)) hz
        rwa [← hXeq, ← hYeq]
  ext p
  rw [mem_lOrderSeq]
  constructor
  · intro hp
    obtain ⟨δ, hδ, P, _, rfl⟩ := ZFSet.mem_prod.mp (hFunc.1 hp)
    have hδle : δ.rank ≤ α := by
      rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδα
      · rw [toZFSet_rank_self]
      · exact le_of_lt ((toZFSet_rank_self α) ▸ ZFSet.rank_lt_of_mem hδα)
    have hOrd : ZFSet.IsOrdinal δ := by
      rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδα
      · exact ZFSet.isOrdinal_toZFSet α
      · exact (ZFSet.isOrdinal_toZFSet α).mem hδα
    have hIH := hAt δ.rank hδle
    rw [hOrd.toZFSet_rank_eq] at hIH
    have hPeq := (isFunction_of_isFunc hFunc).2 _ _ _ hp hIH
    exact ⟨δ.rank, hδle, by rw [hPeq, hOrd.toZFSet_rank_eq]⟩
  · rintro ⟨β, hβα, rfl⟩
    exact hAt β hβα

/-- `lOrderSeq α` satisfies `IsLOrderSeq T ZFSet.omega codedFormulas formOrder α.toZFSet`
whenever `T` contains `finSeqs (lStage β)` and `satRel (lStage β)` for all `β < α`. -/
theorem isLOrderSeq_lOrderSeq {T : Set ZFSet.{u}} {α : Ordinal.{u}}
    (hClosed : ∀ β < α, finSeqs (lStage β) ∈ T ∧ satRel (lStage β) ∈ T) :
    IsLOrderSeq T ZFSet.omega codedFormulas formOrder α.toZFSet (lOrderSeq α) := by
  have hIns : ∀ z, z ∈ insert α.toZFSet α.toZFSet ↔ ∃ β ≤ α, z = β.toZFSet := fun z => by
    rw [ZFSet.mem_insert_iff]
    constructor
    · rintro (rfl | hz)
      · exact ⟨α, le_rfl, rfl⟩
      · have hOrd := (ZFSet.isOrdinal_toZFSet α).mem hz
        exact ⟨z.rank, le_of_lt ((toZFSet_rank_self α) ▸ ZFSet.rank_lt_of_mem hz),
          hOrd.toZFSet_rank_eq.symm⟩
    · rintro ⟨β, hβα, rfl⟩
      rcases lt_or_eq_of_le hβα with hlt | rfl
      · exact Or.inr (Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt)
      · exact Or.inl rfl
  refine ⟨ZFSet.isOrdinal_toZFSet α, ⟨fun p hp => ?_, fun z hz => ?_⟩, fun p hp => ?_,
    ?_, fun β hβα X Y hXY X' Y' hX'Y' => ?_, fun μ hμ hLim X Y hXY => ?_⟩
  · obtain ⟨β, hβα, rfl⟩ := mem_lOrderSeq.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨(hIns _).mpr ⟨β, hβα, rfl⟩, mem_ran.mpr ⟨β.toZFSet, hp⟩⟩
  · obtain ⟨β, hβα, rfl⟩ := (hIns z).mp hz
    refine ⟨ZFSet.pair (lStage β) (lOrder β), (pair_mem_lOrderSeq hβα).mpr rfl,
      fun P hP => (pair_mem_lOrderSeq hβα).mp hP⟩
  · obtain ⟨β, _, rfl⟩ := mem_lOrderSeq.mp hp
    exact ⟨β.toZFSet, lStage β, lOrder β, rfl⟩
  · simpa [lStage_zero, lOrder_zero] using
      (pair_mem_lOrderSeq (α := α) (β := 0) (P := ZFSet.pair (lStage 0) (lOrder 0)) bot_le).mpr rfl
  · have hOrd := (ZFSet.isOrdinal_toZFSet α).mem hβα
    have hlt : β.rank < α := (toZFSet_rank_self α) ▸ ZFSet.rank_lt_of_mem hβα
    rw [← hOrd.toZFSet_rank_eq] at hXY hX'Y'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq (le_of_lt hlt)).mp hXY)
    rw [← toZFSet_succ] at hX'Y'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq (Order.succ_le_of_lt hlt)).mp hX'Y')
    refine ⟨finSeqs (lStage β.rank), (hClosed β.rank hlt).1, satRel (lStage β.rank),
      (hClosed β.rank hlt).2, isFinSeqs_iff.mpr rfl, isSatRel_iff.mpr rfl,
      isDefPowerset_iff.mpr (lStage_succ β.rank), ?_⟩
    rw [lStage_succ]
    exact isDefPowersetOrder_iff.mpr (lOrder_succ β.rank)
  · obtain ⟨γ, hγα, rfl⟩ := (hIns μ).mp hμ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hγα).mp hXY)
    have h0 : γ ≠ 0 := fun h => hLim.2.1 (by simp only [h, Ordinal.toZFSet_zero])
    have hns : ∀ δ, γ ≠ Order.succ δ := fun δ h => by
      have hδmem : δ.toZFSet ∈ γ.toZFSet :=
        Ordinal.toZFSet_mem_toZFSet_iff.mpr (h ▸ Order.lt_succ δ)
      have hInsMem := hLim.2.2 δ.toZFSet hδmem
      rw [← toZFSet_succ, ← h] at hInsMem
      exact ZFSet.mem_irrefl _ hInsMem
    refine ⟨fun z hz => ?_, fun δ hδ X' Y' hXY' => ?_, fun z hz => ?_, fun δ hδ X' Y' hXY' => ?_⟩
    · obtain ⟨δ, hδγ, hzδ⟩ := (mem_lStage_limit h0 hns).mp hz
      exact ⟨δ.toZFSet, Ordinal.toZFSet_mem_toZFSet_iff.mpr hδγ, lStage δ, lOrder δ,
        (pair_mem_lOrderSeq (le_trans (le_of_lt hδγ) hγα)).mpr rfl, hzδ⟩
    · have hOrd := (ZFSet.isOrdinal_toZFSet γ).mem hδ
      have hlt : δ.rank < γ := (toZFSet_rank_self γ) ▸ ZFSet.rank_lt_of_mem hδ
      rw [← hOrd.toZFSet_rank_eq] at hXY'
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp
        ((pair_mem_lOrderSeq (le_trans (le_of_lt hlt) hγα)).mp hXY')
      exact lStage_mono (le_of_lt hlt)
    · obtain ⟨δ, hδγ, hzδ⟩ := (mem_lOrder_limit h0 hns).mp hz
      exact ⟨δ.toZFSet, Ordinal.toZFSet_mem_toZFSet_iff.mpr hδγ, lStage δ, lOrder δ,
        (pair_mem_lOrderSeq (le_trans (le_of_lt hδγ) hγα)).mpr rfl, hzδ⟩
    · have hOrd := (ZFSet.isOrdinal_toZFSet γ).mem hδ
      have hlt : δ.rank < γ := (toZFSet_rank_self γ) ▸ ZFSet.rank_lt_of_mem hδ
      rw [← hOrd.toZFSet_rank_eq] at hXY'
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp
        ((pair_mem_lOrderSeq (le_trans (le_of_lt hlt) hγα)).mp hXY')
      exact fun z hz => (mem_lOrder_limit h0 hns).mpr ⟨δ.rank, hlt, hz⟩

/-- Every finite stage `lStage (n : Ordinal)` is finite (enumerable by a `List`). -/
private theorem lStage_nat_finite (n : ℕ) :
    ∃ l : List ZFSet.{u}, ∀ z, z ∈ lStage (n : Ordinal.{u}) ↔ z ∈ l := by
  classical
  induction n with
  | zero =>
    refine ⟨[], fun z => ?_⟩
    have h0 : ((0 : ℕ) : Ordinal.{u}) = 0 := Nat.cast_zero
    rw [h0, lStage_zero]; simp only [ZFSet.notMem_empty, List.not_mem_nil]
  | succ n ih =>
    obtain ⟨l, hl⟩ := ih
    let mkSet : List ZFSet.{u} → ZFSet.{u} := fun sub =>
      ZFSet.sep (fun z => z ∈ sub) (lStage (n : Ordinal.{u}))
    let cand : List ZFSet.{u} :=
      (l.sublists.map mkSet).filter (fun s => decide (s ∈ lStage ((n + 1 : ℕ) : Ordinal.{u})))
    refine ⟨cand, fun s => ?_⟩
    simp only [cand, List.mem_filter, List.mem_map, decide_eq_true_eq]
    constructor
    · intro hs
      refine ⟨⟨l.filter (fun z => decide (z ∈ s)), List.mem_sublists.mpr (List.filter_sublist), ?_⟩,
        hs⟩
      have hEq : ((n + 1 : ℕ) : Ordinal.{u}) = Order.succ (n : Ordinal.{u}) := by
        rw [Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
      have hSub : s ⊆ lStage (n : Ordinal.{u}) := by
        rw [hEq, lStage_succ] at hs; exact (mem_defPowerset.mp hs).1
      ext z
      simp only [mkSet, ZFSet.mem_sep, List.mem_filter, decide_eq_true_eq]
      exact ⟨fun ⟨_, _, hzs⟩ => hzs, fun hzs => ⟨hSub hzs, (hl z).mp (hSub hzs), hzs⟩⟩
    · rintro ⟨_, hs⟩; exact hs

/-- Every finite `lOrder n` and `lOrderSeq n` lies in `lStage ω`. -/
private theorem lOrder_nat_mem_lStage_omega (n : ℕ) :
    lOrder (n : Ordinal.{u}) ∈ lStage Ordinal.omega0.{u} ∧
    lOrderSeq (n : Ordinal.{u}) ∈ lStage Ordinal.omega0.{u} := by
  classical
  have hOrdMem : ∀ k : ℕ, lOrder (k : Ordinal.{u}) ∈ lStage Ordinal.omega0.{u} := fun k => by
    obtain ⟨l, hl⟩ := lStage_nat_finite.{u} k
    refine finite_mem_lStage_omega
      ⟨(l.flatMap fun a => l.map fun b => ZFSet.pair a b).filter
        (fun q => decide (q ∈ lOrder (k : Ordinal.{u}))), fun q => ?_⟩ fun q hq => ?_
    · simp only [List.mem_filter, List.mem_flatMap, List.mem_map, decide_eq_true_eq]
      constructor
      · intro hq
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((lOrder_props (k : Ordinal.{u})).1.1 hq)
        exact ⟨⟨a, (hl a).mp ha, b, (hl b).mp hb, rfl⟩, hq⟩
      · rintro ⟨_, hq⟩; exact hq
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((lOrder_props (k : Ordinal.{u})).1.1 hq)
      exact pair_mem_lStage_omega (lStage_omega_mem_iff.mpr ⟨k, ha⟩)
        (lStage_omega_mem_iff.mpr ⟨k, hb⟩)
  refine ⟨hOrdMem n, finite_mem_lStage_omega
    ⟨(List.range (n + 1)).map (fun k : ℕ =>
      ZFSet.pair ((k : Ordinal.{u}).toZFSet)
        (ZFSet.pair (lStage (k : Ordinal.{u})) (lOrder (k : Ordinal.{u})))), fun q => ?_⟩
    fun q hq => ?_⟩
  · rw [mem_lOrderSeq, List.mem_map]
    constructor
    · rintro ⟨β, hβn, rfl⟩
      obtain ⟨k, rfl⟩ := Ordinal.lt_omega0.mp
        (lt_of_le_of_lt hβn (Ordinal.lt_omega0.mpr ⟨n, rfl⟩))
      exact ⟨k, List.mem_range.mpr (Nat.lt_succ_of_le (Nat.cast_le.mp hβn)), rfl⟩
    · rintro ⟨k, hk, rfl⟩
      exact ⟨(k : Ordinal.{u}), Nat.cast_le.mpr (Nat.lt_succ_iff.mp (List.mem_range.mp hk)), rfl⟩
  · obtain ⟨β, hβn, rfl⟩ := mem_lOrderSeq.mp hq
    obtain ⟨k, rfl⟩ := Ordinal.lt_omega0.mp
      (lt_of_le_of_lt hβn (Ordinal.lt_omega0.mpr ⟨n, rfl⟩))
    have htoZF : ((k : Ordinal.{u})).toZFSet = zfNat.{u} k := by
      have hRank : ∀ m : ℕ, (zfNat.{u} m).rank = (m : Ordinal.{u}) := fun m => by
        induction m with
        | zero => simp only [zfNat, ZFSet.rank_empty, Nat.cast_zero]
        | succ m ih =>
          rw [zfNat, ZFSet.rank_insert, ih, Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
          exact max_eq_left le_self_add
      rw [← hRank k, (isOrdinal_omega.mem (zfNat_mem_omega k)).toZFSet_rank_eq]
    rw [htoZF]
    exact pair_mem_lStage_omega (zfNat_mem_lStage_omega k)
      (pair_mem_lStage_omega (lStage_omega_mem_iff.mpr ⟨k + 1, by
        simpa [Order.succ_eq_add_one] using lStage_mem_lStage_succ (k : Ordinal.{u})⟩)
        (hOrdMem k))

/-- Limit step for `lOrder_and_lOrderSeq_mem_lStage` (uniform for all limit ordinals `α ≥ ω`). -/
private theorem lOrder_and_lOrderSeq_mem_lStage_limit {α : Ordinal.{u}}
    (hgeW : Ordinal.omega0.{u} ≤ α) (hns : ∀ β, α ≠ Order.succ β)
    (hPrevSeq : ∀ β < α, lOrderSeq β ∈ lStage α) :
    lOrder α ∈ lStage (ordAddNat α 10) ∧ lOrderSeq α ∈ lStage (ordAddNat α 15) := by
  have h0 : α ≠ 0 := ne_of_gt (lt_of_lt_of_le Ordinal.omega0_pos hgeW)
  have hClosed8 : ∀ β < α, finSeqs (lStage β) ∈ lStage (ordAddNat α 8) ∧
      satRel (lStage β) ∈ lStage (ordAddNat α 8) := fun β hβα => by
    have hA : lStage β ∈ lStage (Order.succ α) :=
      lStage_mono (Order.le_succ α) (lStage_mem_of_lt hβα)
    exact ⟨lStage_mono (ordAddNat_le_of_le (by omega : 4 ≤ 8)) (finSeqs_mem_lStage hgeW hA),
      lStage_mono (ordAddNat_le_of_le (by omega : 7 ≤ 8)) (satRel_mem_lStage hgeW hA)⟩
  have hPLt : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ρ 0 ∈ ρ 5 ∧ ∃ β P, ρ 0 = ZFSet.pair β P ∧ β ∈ ρ 1 ∧
        ∃ L ∈ ρ 5, IsLOrderSeq T (ρ 2) (ρ 3) (ρ 4) β L ∧ ρ 0 ∈ L) :=
    (PureDelta0.mem 0 5).toPureFormula.and
      (PureFormula.bex_pair 0 ((PureDelta0.mem 1 3).toPureFormula.and
        (PureFormula.bex 7 ((pureFormula_isLOrderSeq 5 6 7 2 0).and
          (PureDelta0.mem 3 0).toPureFormula))))
  let seqLt := ZFSet.sep (fun q => q ∈ lStage α ∧
      ∃ β P, q = ZFSet.pair β P ∧ β ∈ α.toZFSet ∧
        ∃ L ∈ lStage α, IsLOrderSeq { z | z ∈ lStage (ordAddNat α 8) }
          ZFSet.omega codedFormulas formOrder β L ∧ q ∈ L) (lStage (ordAddNat α 8))
  have hSeqLtMem : seqLt ∈ lStage (ordAddNat α 9) :=
    sep_mem_lStage_succ_of_pureFormula hPLt
      [α.toZFSet, ZFSet.omega, codedFormulas, formOrder, lStage α]
      (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
          rcases hp with rfl | rfl | rfl | rfl | rfl
          · exact lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 8))
              (toZFSet_mem_lStage_succ α)
          · exact lStage_mono
              (le_trans (Order.succ_le_succ hgeW) (ordAddNat_le_of_le (by omega : 1 ≤ 8)))
              omega_mem_lStage_omega_succ
          · exact lStage_mono
              (le_trans (Order.succ_le_succ (Order.succ_le_succ hgeW))
                (ordAddNat_le_of_le (by omega : 2 ≤ 8)))
              codedFormulas_mem_lStage
          · exact lStage_mono
              (le_trans (Order.succ_le_succ (Order.succ_le_succ (Order.succ_le_succ hgeW)))
                (ordAddNat_le_of_le (by omega : 3 ≤ 8)))
              formOrder_mem_lStage
          · exact lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 8))
              (lStage_mem_lStage_succ α))
  have hSeqLtIff : ∀ q, q ∈ seqLt ↔
      ∃ β < α, q = ZFSet.pair β.toZFSet (ZFSet.pair (lStage β) (lOrder β)) := by
    intro q; simp only [seqLt, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, _, β, P, rfl, hβα, L, _, hL, hqL⟩
      have hOrd := (ZFSet.isOrdinal_toZFSet α).mem hβα
      have hlt : β.rank < α := (toZFSet_rank_self α) ▸ ZFSet.rank_lt_of_mem hβα
      rw [← hOrd.toZFSet_rank_eq] at hL hqL
      have hLeq := isLOrderSeq_eq hL
      subst hLeq
      have hPeq := (pair_mem_lOrderSeq le_rfl).mp hqL
      exact ⟨β.rank, hlt, by rw [hPeq, hOrd.toZFSet_rank_eq]⟩
    · rintro ⟨β, hβα, rfl⟩
      have hSeqβ := hPrevSeq β hβα
      have hPairMem : ZFSet.pair β.toZFSet (ZFSet.pair (lStage β) (lOrder β)) ∈ lOrderSeq β :=
        (pair_mem_lOrderSeq le_rfl).mpr rfl
      have hPairLα : ZFSet.pair β.toZFSet (ZFSet.pair (lStage β) (lOrder β)) ∈ lStage α :=
        isTransitive_lStage α _ hSeqβ hPairMem
      exact ⟨lStage_mono (ordAddNat_le_of_le (by omega : 0 ≤ 8)) hPairLα, hPairLα,
        β.toZFSet, ZFSet.pair (lStage β) (lOrder β), rfl,
        Ordinal.toZFSet_mem_toZFSet_iff.mpr hβα, lOrderSeq β, hSeqβ,
        isLOrderSeq_lOrderSeq fun δ hδβ => hClosed8 δ (lt_trans hδβ hβα), hPairMem⟩
  have hPOrd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ β P, ZFSet.pair β P ∈ ρ 1 ∧ ∃ X Y, P = ZFSet.pair X Y ∧ ρ 0 ∈ Y) :=
    PureDelta0.bex_pair_mem 1 (PureDelta0.bex_pair 0 (PureDelta0.mem 4 0))
  have hOrdEq : lOrder α =
      ZFSet.sep (fun p => ∃ β P, ZFSet.pair β P ∈ seqLt ∧ ∃ X Y, P = ZFSet.pair X Y ∧ p ∈ Y)
        (lStage (ordAddNat α 9)) := by
    ext p; rw [ZFSet.mem_sep, mem_lOrder_limit h0 hns]
    constructor
    · rintro ⟨β, hβα, hp⟩
      have hpLα : p ∈ lStage α := by
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((lOrder_props β).1.1 hp)
        exact lStage_mono (le_of_lt (ordAddNat_lt_limit hβα hns 2))
          (pair_mem_lStage_add_two hx hy)
      exact ⟨lStage_mono (ordAddNat_le_of_le (by omega : 0 ≤ 9)) hpLα,
        β.toZFSet, ZFSet.pair (lStage β) (lOrder β),
        (hSeqLtIff _).mpr ⟨β, hβα, rfl⟩, lStage β, lOrder β, rfl, hp⟩
    · rintro ⟨_, β, P, hmem, X, Y, rfl, hp⟩
      obtain ⟨γ, hγα, heq⟩ := (hSeqLtIff _).mp hmem
      obtain ⟨_, hP⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hP
      exact ⟨γ, hγα, hp⟩
  have hOrdLim : lOrder α ∈ lStage (ordAddNat α 10) := by
    rw [hOrdEq]
    exact sep_mem_lStage_succ_of_pureDelta0 hPOrd [seqLt]
      (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
          exact hp ▸ hSeqLtMem)
  have hSeqLim : lOrderSeq α ∈ lStage (ordAddNat α 15) := by
    have hSeqEq : lOrderSeq α =
        insert (ZFSet.pair α.toZFSet (ZFSet.pair (lStage α) (lOrder α))) seqLt := by
      ext q; rw [ZFSet.mem_insert_iff, mem_lOrderSeq, hSeqLtIff]
      constructor
      · rintro ⟨β, hβα, rfl⟩
        rcases lt_or_eq_of_le hβα with hlt | rfl
        · exact Or.inr ⟨β, hlt, rfl⟩
        · exact Or.inl rfl
      · rintro (rfl | ⟨β, hβα, rfl⟩)
        · exact ⟨α, le_rfl, rfl⟩
        · exact ⟨β, le_of_lt hβα, rfl⟩
    rw [hSeqEq]
    have hPair1 : ZFSet.pair (lStage α) (lOrder α) ∈ lStage (ordAddNat α 12) :=
      pair_mem_lStage_add_two
        (lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 10)) (lStage_mem_lStage_succ α))
        hOrdLim
    have hPair2 : ZFSet.pair α.toZFSet (ZFSet.pair (lStage α) (lOrder α)) ∈
        lStage (ordAddNat α 14) :=
      pair_mem_lStage_add_two
        (lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 12)) (toZFSet_mem_lStage_succ α))
        hPair1
    exact insert_mem_lStage_succ hPair2
      (lStage_mono (ordAddNat_le_of_le (by omega : 9 ≤ 14)) hSeqLtMem)
  exact ⟨hOrdLim, hSeqLim⟩

/-- Unified stage membership bound for `lOrder α` and `lOrderSeq α`: for every ordinal `α`,
`lOrder α ∈ lStage (max α ω + 10)` and `lOrderSeq α ∈ lStage (max α ω + 15)`. -/
theorem lOrder_and_lOrderSeq_mem_lStage (α : Ordinal.{u}) :
    lOrder α ∈ lStage (ordAddNat (max α Ordinal.omega0.{u}) 10) ∧
    lOrderSeq α ∈ lStage (ordAddNat (max α Ordinal.omega0.{u}) 15) := by
  refine WellFounded.induction
    (C := fun α : Ordinal.{u} =>
      lOrder α ∈ lStage (ordAddNat (max α Ordinal.omega0.{u}) 10) ∧
      lOrderSeq α ∈ lStage (ordAddNat (max α Ordinal.omega0.{u}) 15))
    (wellFounded_lt (α := Ordinal.{u})) α fun α ih => ?_
  by_cases hltW : α < Ordinal.omega0.{u}
  · obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp hltW
    have hmax : max (n : Ordinal.{u}) Ordinal.omega0.{u} = Ordinal.omega0.{u} :=
      max_eq_right (le_of_lt hltW)
    rw [hmax]
    obtain ⟨h1, h2⟩ := lOrder_nat_mem_lStage_omega.{u} n
    exact ⟨lStage_mono (ordAddNat_le_of_le (by omega : 0 ≤ 10)) h1,
      lStage_mono (ordAddNat_le_of_le (by omega : 0 ≤ 15)) h2⟩
  · have hgeW : Ordinal.omega0.{u} ≤ α := le_of_not_gt hltW
    have hmax : max α Ordinal.omega0.{u} = α := max_eq_left hgeW
    rw [hmax]
    by_cases hS : ∃ β, α = Order.succ β
    · obtain ⟨β, rfl⟩ := hS
      have hβgeW : Ordinal.omega0.{u} ≤ β := by
        rcases lt_or_ge β Ordinal.omega0.{u} with hlt | hge
        · exfalso
          exact not_lt_of_ge hgeW (Ordinal.isSuccLimit_omega0.succ_lt hlt)
        · exact hge
      obtain ⟨hOrdβ, hSeqβ⟩ := ih β (Order.lt_succ β)
      rw [max_eq_left hβgeW] at hOrdβ hSeqβ
      have hAdd : ∀ (γ : Ordinal.{u}) (k : ℕ),
          Order.succ (ordAddNat γ k) = ordAddNat (Order.succ γ) k := fun γ k => by
        induction k with
        | zero => rfl
        | succ k ihk => simp only [ordAddNat, ihk]
      have hOrdSucc : lOrder (Order.succ β) ∈ lStage (ordAddNat (Order.succ β) 10) := by
        rw [lOrder_succ, ← hAdd β 10]
        exact defPowersetOrder_mem_lStage_succ hβgeW (ordAddNat_le_of_le (by omega : 7 ≤ 10))
          (lStage_mem_lStage_succ β)
          (lStage_mono (ordAddNat_le_of_le (by omega : 2 ≤ 10))
            (lStage_succ β ▸ lStage_mem_lStage_succ (Order.succ β)))
          hOrdβ
          fun X hX Y hY => lStage_mono (ordAddNat_le_of_le (by omega : 3 ≤ 10))
            (pair_mem_lStage_add_two (lStage_succ β ▸ hX) (lStage_succ β ▸ hY))
      have hSeqSucc : lOrderSeq (Order.succ β) ∈ lStage (ordAddNat (Order.succ β) 15) := by
        have hSeqEq : lOrderSeq (Order.succ β) =
            insert (ZFSet.pair (Order.succ β).toZFSet
              (ZFSet.pair (lStage (Order.succ β)) (lOrder (Order.succ β)))) (lOrderSeq β) := by
          ext q; rw [ZFSet.mem_insert_iff, mem_lOrderSeq, mem_lOrderSeq]
          constructor
          · rintro ⟨γ, hγ, rfl⟩
            rcases lt_or_eq_of_le hγ with hlt | rfl
            · exact Or.inr ⟨γ, Order.lt_succ_iff.mp hlt, rfl⟩
            · exact Or.inl rfl
          · rintro (rfl | ⟨γ, hγ, rfl⟩)
            · exact ⟨Order.succ β, le_rfl, rfl⟩
            · exact ⟨γ, le_trans hγ (Order.le_succ β), rfl⟩
        rw [hSeqEq, ← hAdd β 15]
        have hPair1 : ZFSet.pair (lStage (Order.succ β)) (lOrder (Order.succ β)) ∈
            lStage (ordAddNat β 13) := by
          have h1 : lStage (Order.succ β) ∈ lStage (ordAddNat β 11) :=
            lStage_mono (ordAddNat_le_of_le (by omega : 2 ≤ 11))
              (lStage_mem_lStage_succ (Order.succ β))
          have h2 : lOrder (Order.succ β) ∈ lStage (ordAddNat β 11) := by
            simpa only [ordAddNat, Order.succ_eq_add_one] using hOrdSucc
          exact pair_mem_lStage_add_two h1 h2
        have hPair2 : ZFSet.pair (Order.succ β).toZFSet
            (ZFSet.pair (lStage (Order.succ β)) (lOrder (Order.succ β))) ∈
            lStage (ordAddNat β 15) :=
          pair_mem_lStage_add_two
            (lStage_mono (ordAddNat_le_of_le (by omega : 2 ≤ 13))
              (toZFSet_mem_lStage_succ (Order.succ β))) hPair1
        exact insert_mem_lStage_succ hPair2 hSeqβ
      exact ⟨hOrdSucc, hSeqSucc⟩
    · have hns : ∀ β, α ≠ Order.succ β := fun β h => hS ⟨β, h⟩
      refine lOrder_and_lOrderSeq_mem_lStage_limit hgeW hns fun β hβα => ?_
      by_cases hβW : β < Ordinal.omega0.{u}
      · obtain ⟨k, rfl⟩ := Ordinal.lt_omega0.mp hβW
        exact lStage_mono hgeW (lOrder_nat_mem_lStage_omega k).2
      · have hStep := (ih β hβα).2
        rw [max_eq_left (le_of_not_gt hβW)] at hStep
        exact lStage_mono (le_of_lt (ordAddNat_lt_limit hβα hns 15)) hStep

theorem lOrder_mem_lStage (α : Ordinal.{u}) :
    lOrder α ∈ lStage (ordAddNat (max α Ordinal.omega0.{u}) 10) :=
  (lOrder_and_lOrderSeq_mem_lStage α).1

theorem lOrderSeq_mem_lStage (α : Ordinal.{u}) :
    lOrderSeq α ∈ lStage (ordAddNat (max α Ordinal.omega0.{u}) 15) :=
  (lOrder_and_lOrderSeq_mem_lStage α).2

end TopologyByExample.Forcing
