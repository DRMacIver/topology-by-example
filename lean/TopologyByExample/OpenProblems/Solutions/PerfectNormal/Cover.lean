/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Selection
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Recursion

/-!
# Small covers without countable subcovers

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

/-- A countably compact, noncompact space admits an internal family of at most `ω₁` open sets
whose union has no internally countable subcover. -/
theorem small_bad_cover {M : Set ZFSet.{0}} [TransitiveModel M] {X T : ZFSet.{0}}
    (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T) (hn : ¬ CompactIn M X T false) :
    ∃ A ∈ M, A ⊆ T ∧ HasInjectionIn M A (aleph1In M) ∧
      ∀ C ∈ M, C ⊆ A → IsCountableIn M C → ¬ (ZFSet.sUnion A ⊆ ZFSet.sUnion C) := by
  have hFail : ¬ ∀ F ∈ M, F ⊆ T → Covers X F → FiniteSubcoverIn M X F :=
    fun h => hn fun F hF hf => h F hF hf.1 hf.2
  push Not at hFail
  obtain ⟨F, hFM, hFT, hCov, hNoFinite⟩ := hFail
  have hNoCount {G : ZFSet.{0}} (hGM : G ∈ M) (hGF : G ⊆ F) (hGC : IsCountableIn M G) :
      ¬ Covers X G := by
    intro hG
    obtain ⟨H, hHM, hHG, hHC, hFin⟩ := hb.2.2.2 G hGM ⟨hGF.trans hFT, hG⟩ hGC
    exact hNoFinite ⟨H, hHM, hHG.trans hGF, hHC, hFin⟩
  let supported (p : ZFSet.{0}) : Prop :=
    ∃ x ∈ X, ∃ U ∈ F, p = ZFSet.pair x U ∧ x ∈ U
  let P := ZFSet.sep supported (ZFSet.prod X T)
  have hSupported : Definable1 M supported :=
    Delta0Pred.toDefinable <| Delta0Pred.bex_const trans hx (Delta0Pred.bex_const trans hFM
      ((Delta0Pred.isPair trans nonempty 1 0 2).and (Delta0Pred.mem nonempty 1 0)))
  have hPM : P ∈ M := sep_mem_of_definable hSupported (prod_mem hx ht)
  have hP {p : ZFSet.{0}} (hp : p ∈ P) : supported p := (ZFSet.mem_sep.mp hp).2
  have hPair {x U : ZFSet.{0}} (hxX : x ∈ X) (hUF : U ∈ F) (hxU : x ∈ U) :
      ZFSet.pair x U ∈ P :=
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxX, hFT hUF⟩, x, hxX, U, hUF, rfl, hxU⟩
  let R (p q : ZFSet.{0}) : Prop :=
    ∃ x ∈ X, ∃ U ∈ F, ∃ y ∈ X, ∃ V ∈ F,
      p = ZFSet.pair x U ∧ q = ZFSet.pair y V ∧ y ∉ U
  have hR : Definable2 M R :=
    Delta0Pred.toDefinable <| Delta0Pred.bex_const trans hx (Delta0Pred.bex_const trans hFM
      (Delta0Pred.bex_const trans hx (Delta0Pred.bex_const trans hFM
        ((Delta0Pred.isPair trans nonempty 3 2 4).and
          ((Delta0Pred.isPair trans nonempty 1 0 5).and (Delta0Pred.mem nonempty 1 2).not)))))
  let second (p U : ZFSet.{0}) : Prop := ∃ x ∈ X, p = ZFSet.pair x U
  have hSecond : Definable2 M second :=
    (Delta0Pred.bex_const trans hx (Delta0Pred.isPair trans nonempty 0 2 1)).toDefinable
  have hExtend : ∀ E ∈ M, E ⊆ P → IsCountableIn M E → ∃ q ∈ P, ∀ p ∈ E, R p q := by
    intro E hEM hEP hEC
    obtain ⟨G, hGM, hGF, hGC, hRepr, _⟩ := selectCountable hEM hFM hEC hSecond (by
      intro p hp
      obtain ⟨x, hxX, U, hUF, heq, _⟩ := hP (hEP hp)
      exact ⟨U, hUF, x, hxX, heq⟩)
    have hMiss := hNoCount hGM hGF hGC
    unfold Covers at hMiss
    push Not at hMiss
    obtain ⟨y, hy, hAvoid⟩ := hMiss
    obtain ⟨V, hVF, hyV⟩ := hCov y hy
    refine ⟨ZFSet.pair y V, hPair hy hVF hyV, fun p hp => ?_⟩
    obtain ⟨U, hUG, x, hxX, heq⟩ := hRepr p hp
    exact ⟨x, hxX, U, hGF hUG, y, hy, V, hVF, heq, rfl, hAvoid U hUG⟩
  obtain ⟨D, hDM, hDP, hDsmall, hDextend, _⟩ := longChain hPM hR hExtend
  have hDprod : D ⊆ ZFSet.prod X T := hDP.trans ZFSet.sep_subset
  refine ⟨ran D, ran_mem hDM, ?_, small_ran hDM hx ht hDprod hDsmall, ?_⟩
  · intro U hU
    obtain ⟨x, hxU⟩ := mem_ran.mp hU
    exact (ZFSet.pair_mem_prod.mp (hDprod hxU)).2
  · intro C hCM hCD hCC hCover
    have hSecond' : Definable2 M (fun U p => second p U) :=
      (Delta0Pred.bex_const trans hx (Delta0Pred.isPair trans nonempty 0 1 2)).toDefinable
    obtain ⟨E, hEM, hED, hEC, hRepr, _⟩ := selectCountable hCM hDM hCC hSecond' (by
      intro U hU
      obtain ⟨x, hxU⟩ := mem_ran.mp (hCD hU)
      exact ⟨ZFSet.pair x U, hxU, x, (ZFSet.pair_mem_prod.mp (hDprod hxU)).1, rfl⟩)
    obtain ⟨q, hqD, hUpper⟩ := hDextend E hEM hED hEC
    obtain ⟨y, _, V, _, rfl, hyV⟩ := hP (hDP hqD)
    have hyD := ZFSet.mem_sUnion.mpr ⟨V, mem_ran.mpr ⟨y, hqD⟩, hyV⟩
    obtain ⟨U, hUC, hyU⟩ := ZFSet.mem_sUnion.mp (hCover hyD)
    obtain ⟨p, hpE, x, _, rfl⟩ := hRepr U hUC
    obtain ⟨x', _, U', _, y', _, V', _, hp, hq, hNotMem⟩ := hUpper _ hpE
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hq
    exact hNotMem hyU

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
