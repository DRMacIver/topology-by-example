/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.Cardinals.Regular
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
import Mathlib.Tactic.Lemma

/-!
# The power set of a ground model set in an extension

The power set of a ground model set `A` in an extension by `P` injects into the ground model power
set of `P × A`.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- For every set `A ∈ M`, `𝒫^{M[G]}(A)` injects inside `M[G]` into `𝒫^M(poset.P × A)`. -/
theorem forcing_powersetIn_bound (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {A : ZFSet.{u}} (hAM : A ∈ M.carrier) :
    let MG := (M.extend poset hG).carrier
    HasInjectionIn MG (TransitiveModel.powersetIn MG A)
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A)) := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hPA : ZFSet.prod poset.P A ∈ M.carrier := TransitiveModel.prod_mem poset.P_mem hAM
  have hPowPA : TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A) ∈ M.carrier :=
    TransitiveModel.powersetIn_mem hPA
  have hPowPAM : TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A) ∈ MG := hSub hPowPA
  have hPowAM : TransitiveModel.powersetIn MG A ∈ MG := TransitiveModel.powersetIn_mem (hSub hAM)
  have hGSetM : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  -- Define surjection `Φ : 𝒫^M(P × A) ↠ 𝒫^{MG}(A)` by `Φ(S) = { a ∈ A | ∃ p ∈ G, (p, a) ∈ S }`.
  let Φ := ZFSet.sep (fun pr =>
      ∃ S ∈ TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A),
      ∃ X ∈ TransitiveModel.powersetIn MG A, pr = ZFSet.pair S X ∧
        (∀ a ∈ X, ∃ p ∈ genericSet poset G, ZFSet.pair p a ∈ S) ∧
        (∀ a ∈ A, (∃ p ∈ genericSet poset G, ZFSet.pair p a ∈ S) → a ∈ X))
    (ZFSet.prod (TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A))
      (TransitiveModel.powersetIn MG A))
  have hΦM : Φ ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ S ∈ ρ 1, ∃ X ∈ ρ 2, ρ 0 = ZFSet.pair S X ∧
          (∀ a ∈ X, ∃ p ∈ ρ 3, ZFSet.pair p a ∈ S) ∧
          (∀ a ∈ ρ 4, (∃ p ∈ ρ 3, ZFSet.pair p a ∈ S) → a ∈ X)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.pair_mem 0 1 3))).and
         (PureDelta0.ball 6 ((PureDelta0.bex 6 (PureDelta0.pair_mem 0 1 3)).imp
           (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A),
       TransitiveModel.powersetIn MG A, genericSet poset G, A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hPowPAM
        · exact hPowAM
        · exact hGSetM
        · exact hSub hAM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hPowPAM hPowAM)
  have hSurj : HasSurjectionIn MG
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A))
      (TransitiveModel.powersetIn MG A) := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun S hS => ?_⟩, fun X hX => ?_⟩
    · have hSM : S ∈ MG := TransitiveModel.trans hPowPAM hS
      let Y := ZFSet.sep (fun a => ∃ p ∈ genericSet poset G, ZFSet.pair p a ∈ S) A
      have hYM : Y ∈ MG := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair p (ρ 0) ∈ ρ 2) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
        have hD1 := hRaw.toDefinable1 (M := MG) [genericSet poset G, S] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (hSub hAM)
      have hYIn : Y ∈ TransitiveModel.powersetIn MG A :=
        (TransitiveModel.mem_powersetIn (hSub hAM)).mpr ⟨hYM, ZFSet.sep_subset⟩
      refine ⟨Y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hS, hYIn⟩, S, hS, Y, hYIn, rfl,
        fun a ha => (ZFSet.mem_sep.mp ha).2, fun a ha h => ZFSet.mem_sep.mpr ⟨ha, h⟩⟩,
        fun Y' hY' => ?_⟩
      obtain ⟨_, _, _, _, hY'In, hp, h1, h2⟩ := ZFSet.mem_sep.mp hY'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hY'Sub := ((TransitiveModel.mem_powersetIn (hSub hAM)).mp hY'In).2
      ext a; rw [ZFSet.mem_sep]
      exact ⟨fun ha => ⟨hY'Sub ha, h1 a ha⟩, fun ⟨haA, hex⟩ => h2 a haA hex⟩
    · obtain ⟨hXMG, hXSub⟩ := (TransitiveModel.mem_powersetIn (hSub hAM)).mp hX
      obtain ⟨τ, hτM, hτName, hXeq⟩ := hXMG
      -- Form `S = { (p, a) ∈ P × A | ForcesMem poset p (check poset.one a) τ } ∈ M`.
      let S := ZFSet.sep (fun pr =>
          ∃ p ∈ poset.P, ∃ a ∈ A, pr = ZFSet.pair p a ∧ ForcesMem poset p (check poset.one a) τ)
        (ZFSet.prod poset.P A)
      have hSM : S ∈ M.carrier := by
        have hTrans := TransitiveModel.trans (M := M.carrier)
        have hNe := TransitiveModel.nonempty (M := M.carrier)
        have hChkDef : Definable2 M.carrier (fun a c => c = check poset.one a) :=
          definable2_check poset.one_mem
        have hFMDef : Definable3 M.carrier (fun p σ τ => ForcesMem poset p σ τ) :=
          definable3_forcesMem poset
        have hInner : DefinablePred M.carrier (fun ρ =>
            ρ 2 = ZFSet.pair (ρ 1) (ρ 0) ∧
            ∃ c ∈ M.carrier, c = check poset.one (ρ 0) ∧ ForcesMem poset (ρ 1) c τ) :=
          (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (DefinablePred.ex
              ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                ((hFMDef.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | n => n)).spec hτM)))
        have hD1 : Definable1 M.carrier (fun pr =>
            ∃ p ∈ poset.P, ∃ a ∈ A, pr = ZFSet.pair p a ∧
              ∃ c ∈ M.carrier, c = check poset.one a ∧ ForcesMem poset p c τ) :=
          DefinablePred.bex_const hTrans poset.P_mem
            (DefinablePred.bex_const hTrans hAM hInner)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          refine exists_congr fun p => and_congr_right fun _ =>
            exists_congr fun a => and_congr_right fun ha => and_congr_right fun _ => ?_
          exact ⟨fun ⟨c, _, hce, hF⟩ => hce ▸ hF, fun hF =>
            ⟨check poset.one a, check_mem poset.one_mem (hTrans hAM ha), rfl, hF⟩⟩) hPA
      have hSIn : S ∈ TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A) :=
        (TransitiveModel.mem_powersetIn hPA).mpr ⟨hSM, ZFSet.sep_subset⟩
      have hMemS : ∀ p a, ZFSet.pair p a ∈ S ↔
          p ∈ poset.P ∧ a ∈ A ∧ ForcesMem poset p (check poset.one a) τ := by
        intro p a; simp only [S, ZFSet.mem_sep, ZFSet.pair_mem_prod]
        constructor
        · rintro ⟨⟨hp, ha⟩, _, _, _, _, heq, hF⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq; exact ⟨hp, ha, hF⟩
        · rintro ⟨hp, ha, hF⟩; exact ⟨⟨hp, ha⟩, p, hp, a, ha, rfl, hF⟩
      refine ⟨S, hSIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hSIn, hX⟩,
        S, hSIn, X, hX, rfl, fun a haX => ?_, fun a haA ⟨p, hpG, hpaS⟩ => ?_⟩⟩
      · have haA : a ∈ A := hXSub haX
        have haM : a ∈ M.carrier := TransitiveModel.trans hAM haA
        have hValMem : val G (check poset.one a) ∈ val G τ := by
          rw [val_check hG.one_mem, hXeq]; exact haX
        obtain ⟨p, hpG, hpF⟩ := (truth_mem hG (check_mem poset.one_mem haM) hτM
          (isName_check poset.one_mem_P a) hτName).mp hValMem
        exact ⟨p, (mem_genericSet hG.subset).mpr hpG, (hMemS p a).mpr ⟨hG.subset hpG, haA, hpF⟩⟩
      · have hpG' : p ∈ G := (mem_genericSet hG.subset).mp hpG
        have haM : a ∈ M.carrier := TransitiveModel.trans hAM haA
        have hpF := ((hMemS p a).mp hpaS).2.2
        have hValMem := (truth_mem hG (check_mem poset.one_mem haM) hτM
          (isName_check poset.one_mem_P a) hτName).mpr ⟨p, hpG', hpF⟩
        rw [val_check hG.one_mem, hXeq] at hValMem
        exact hValMem
  exact hasInjectionIn_of_hasSurjectionIn hPowAM hPowPAM hSurj

/-- `ForcesMem poset q (check poset.one (ZFSet.pair x y)) τ` is definable in `M`. -/
theorem definable3_forcesCheckPairMem (poset : ForcingPoset M) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    Definable3 M (fun q x y => ForcesMem poset q (check poset.one (ZFSet.pair x y)) τ) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hCk := definable2_check (M := M) poset.one_mem
  have hFM := definable3_forcesMem poset
  have hFMτ : Definable2 M (fun q c => ForcesMem poset q c τ) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : DefinablePred M (fun ρ =>
      ∃ pr ∈ M, pr = ZFSet.pair (ρ 1) (ρ 2) ∧
      ∃ c ∈ M, c = check poset.one pr ∧ ForcesMem poset (ρ 0) c τ) :=
    (DefinablePred.ex ((Delta0Pred.isPair hT hNe 2 3 0).toDefinable.and
      (DefinablePred.ex ((hCk.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (hFMτ.reindex (fun | 0 => 2 | 1 => 0 | n => n)))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ =>
    ⟨fun ⟨_, _, h1, _, _, h2, hF⟩ => by dsimp only at h1 h2 hF ⊢; rw [← h1, ← h2]; exact hF,
     fun hF => by
       have hprM := TransitiveModel.pair_mem (hρ 1) (hρ 2)
       exact ⟨_, hprM, rfl, _, check_mem poset.one_mem hprM, rfl, hF⟩⟩

end TopologyByExample.Forcing
