/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Selection
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Recursion
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Thin

/-!
# Countable subcovers from separation of countable subsets

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing

private def separatedPair (F T p q : ZFSet.{0}) : Prop :=
  ∃ x ∈ F, ∃ U ∈ T, ∃ y ∈ F, ∃ V ∈ T,
    p = ZFSet.pair x U ∧ q = ZFSet.pair y V ∧ x ∉ V ∧ y ∉ U

private theorem separatedPair_iff {F T x U y V : ZFSet.{0}}
    (hx : x ∈ F) (hU : U ∈ T) (hy : y ∈ F) (hV : V ∈ T) :
    separatedPair F T (ZFSet.pair x U) (ZFSet.pair y V) ↔ x ∉ V ∧ y ∉ U := by
  constructor
  · rintro ⟨a, _, W, _, b, _, Z, _, hp, hq, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
    exact h
  · exact fun h => ⟨x, hx, U, hU, y, hy, V, hV, rfl, rfl, h⟩

/-- If each countable subset can be avoided by neighbourhoods away from a countable
part of an open cover, that cover has a countable subcover of the given set. -/
theorem discrete_cover {M : Set ZFSet.{0}} [TransitiveModel M] {X T A F : ZFSet.{0}}
    (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T) (ha : A ∈ M) (hao : A ⊆ T)
    (hf : F ∈ M) (hfx : F ⊆ X) (hcov : F ⊆ ZFSet.sUnion A)
    (hc : ∀ D ∈ M, D ⊆ F → IsCountableIn M D →
      ∃ B ∈ M, B ⊆ A ∧ IsCountableIn M B ∧
        ∀ x ∈ F, x ∉ ZFSet.sUnion B → ∃ W ∈ T, x ∈ W ∧ ∀ y ∈ D, y ∉ W) :
    ∃ B ∈ M, B ⊆ A ∧ IsCountableIn M B ∧ F ⊆ ZFSet.sUnion B := by
  classical
  by_contra h
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let admissible (x U : ZFSet.{0}) := x ∈ U ∧ ∃ V ∈ A, U ⊆ V
  let S := ZFSet.pairSep admissible F T
  have hAdmissible : Definable2 M admissible :=
    ((Delta0Pred.mem hNe 0 1).and (Delta0Pred.bex_const hTrans ha
      (Delta0Pred.subset hTrans hNe 2 0))).toDefinable
  have hSM : S ∈ M := TransitiveModel.pairSep_mem hAdmissible hf ht
  have hSsub : S ⊆ ZFSet.prod F T := by
    intro p hp
    obtain ⟨x, hxF, U, hUT, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hxF, hUT⟩
  have hPair {x U : ZFSet.{0}} (hp : ZFSet.pair x U ∈ S) :
      x ∈ F ∧ U ∈ T ∧ x ∈ U ∧ ∃ V ∈ A, U ⊆ V := by
    obtain ⟨y, hyF, V, hVT, heq, hyV, hSub⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hyF, hVT, hyV, hSub⟩
  have hSep : Definable2 M (separatedPair F T) :=
    (Delta0Pred.bex_const hTrans hf (Delta0Pred.bex_const hTrans ht
      (Delta0Pred.bex_const hTrans hf (Delta0Pred.bex_const hTrans ht
        ((Delta0Pred.isPair hTrans hNe 3 2 4).and
          ((Delta0Pred.isPair hTrans hNe 1 0 5).and
            ((Delta0Pred.mem hNe 3 0).not.and (Delta0Pred.mem hNe 1 2).not))))))).toDefinable
  have hControl : Definable2 M (fun p V =>
      ∃ x ∈ F, ∃ U ∈ T, p = ZFSet.pair x U ∧ U ⊆ V) :=
    (Delta0Pred.bex_const hTrans hf (Delta0Pred.bex_const hTrans ht
      ((Delta0Pred.isPair hTrans hNe 1 0 2).and
        (Delta0Pred.subset hTrans hNe 0 3)))).toDefinable
  have hStep : ∀ C ∈ M, C ⊆ S → IsCountableIn M C →
      ∃ q ∈ S, ∀ p ∈ C, separatedPair F T p q := by
    intro C hCM hCS hC
    have hDom : dom C ⊆ F := by
      intro x hxD
      obtain ⟨U, hU⟩ := mem_dom.mp hxD
      exact (hPair (hCS hU)).1
    have hDomC := countable_dom hCM hf ht (fun _ hp => hSsub (hCS hp)) hC
    obtain ⟨B, hBM, hBA, hBC, hAvoid⟩ := hc (dom C) (dom_mem hCM) hDom hDomC
    obtain ⟨E, hEM, hEA, hEC, hRefine, _⟩ := selectCountable hCM ha hC hControl (by
      intro p hp
      obtain ⟨x, hxF, U, hUT, rfl, _, V, hVA, hUV⟩ := ZFSet.mem_pairSep.mp (hCS hp)
      exact ⟨V, hVA, x, hxF, U, hUT, rfl, hUV⟩)
    have hBEA : B ∪ E ⊆ A := fun x hxBE =>
      (ZFSet.mem_union.mp hxBE).elim (fun hxB => hBA hxB) (fun hxE => hEA hxE)
    have hBEC := isCountableIn_union hBM hEM hBC hEC
    have hmiss : ¬ F ⊆ ZFSet.sUnion (B ∪ E) :=
      fun hCover => h ⟨B ∪ E, TransitiveModel.union_mem hBM hEM, hBEA, hBEC, hCover⟩
    have hex : ∃ x ∈ F, x ∉ ZFSet.sUnion (B ∪ E) := by
      by_contra! hAll
      exact hmiss fun x hxF => hAll x hxF
    obtain ⟨x, hxF, hxNot⟩ := hex
    have hxUB : x ∉ ZFSet.sUnion B := by
      intro hxB
      obtain ⟨U, hU, hxU⟩ := ZFSet.mem_sUnion.mp hxB
      exact hxNot (ZFSet.mem_sUnion.mpr ⟨U, ZFSet.mem_union.mpr (Or.inl hU), hxU⟩)
    obtain ⟨W, hWT, hxW, hWavoid⟩ := hAvoid x hxF hxUB
    obtain ⟨V, hVA, hxV⟩ := ZFSet.mem_sUnion.mp (hcov hxF)
    obtain ⟨U, hUT, hxU, hUW, hUV⟩ := intersect_open hb.1 hWT (hao hVA) hxW hxV
    refine ⟨ZFSet.pair x U, ZFSet.mem_pairSep.mpr ⟨x, hxF, U, hUT, rfl, hxU, V, hVA, hUV⟩, ?_⟩
    intro p hp
    obtain ⟨L, hLE, y, hyF, K, hKT, rfl, hKL⟩ := hRefine p hp
    refine (separatedPair_iff hyF hKT hxF hUT).mpr ⟨?_, ?_⟩
    · exact fun hyU => hWavoid y (mem_dom.mpr ⟨K, hp⟩) (hUW hyU)
    · exact fun hxK => hxNot (ZFSet.mem_sUnion.mpr ⟨L, ZFSet.mem_union.mpr (Or.inr hLE), hKL hxK⟩)
  obtain ⟨D, hDM, hDS, _, hUpper, hChain⟩ := longChain hSM hSep hStep
  have hDomM := dom_mem hDM
  have hRanM := ran_mem hDM
  have hDomX : dom D ⊆ X := by
    intro x hd
    obtain ⟨U, hp⟩ := mem_dom.mp hd
    exact hfx (hPair (hDS hp)).1
  have hRanT : ran D ⊆ T := by
    intro U hU
    obtain ⟨x, hp⟩ := mem_ran.mp hU
    exact (hPair (hDS hp)).2.1
  have hDomCover : ∀ x ∈ dom D, ∃ U ∈ ran D, x ∈ U := by
    intro x hd
    obtain ⟨U, hp⟩ := mem_dom.mp hd
    exact ⟨U, mem_ran.mpr ⟨x, hp⟩, (hPair (hDS hp)).2.2.1⟩
  have hThin : ∀ U ∈ ran D, IsFiniteIn M (dom D ∩ U) := by
    intro U hU
    obtain ⟨x, hp⟩ := mem_ran.mp hU
    obtain ⟨hxF, hUT, _, _⟩ := hPair (hDS hp)
    have hUM := hTrans ht hUT
    have hxM := hTrans hf hxF
    have hSub : dom D ∩ U ⊆ ({x} : ZFSet.{0}) := by
      intro y hy
      obtain ⟨K, hq⟩ := mem_dom.mp (ZFSet.mem_inter.mp hy).1
      obtain ⟨hyF, hKT, _, _⟩ := hPair (hDS hq)
      apply ZFSet.mem_singleton.mpr
      by_contra hne
      have hDifferent : ZFSet.pair x U ≠ ZFSet.pair y K :=
        fun heq => hne ((ZFSet.pair_inj.mp heq).1.symm)
      have hSep := hChain _ hp _ hq hDifferent
      exact (hSep.elim (fun hR => ((separatedPair_iff hxF hUT hyF hKT).mp hR).2)
        (fun hR => ((separatedPair_iff hyF hKT hxF hUT).mp hR).1)) (ZFSet.mem_inter.mp hy).2
    exact isFiniteIn_of_subset (TransitiveModel.inter_mem hDomM hUM)
      (TransitiveModel.singleton_mem hxM) hSub
      (isFiniteIn_insert hxM (TransitiveModel.empty_mem M) isFiniteIn_empty)
  have hDomC := no_thin hx ht hb hRanM hRanT hDomM hDomX hDomCover hThin
  have hRep : Definable2 M (fun x p => ∃ U ∈ T, p = ZFSet.pair x U) :=
    (Delta0Pred.bex_const hTrans ht (Delta0Pred.isPair hTrans hNe 1 0 2)).toDefinable
  obtain ⟨C, hCM, hCD, hCC, hChoice, _⟩ := selectCountable hDomM hDM hDomC hRep (by
    intro x hd
    obtain ⟨U, hp⟩ := mem_dom.mp hd
    exact ⟨ZFSet.pair x U, hp, U, (hPair (hDS hp)).2.1, rfl⟩)
  obtain ⟨q, hq, hAbove⟩ := hUpper C hCM hCD hCC
  obtain ⟨x, hxF, U, hUT, rfl, hxU, _⟩ := ZFSet.mem_pairSep.mp (hDS hq)
  obtain ⟨p, hp, V, hVT, rfl⟩ := hChoice x (mem_dom.mpr ⟨U, hq⟩)
  exact ((separatedPair_iff hxF hVT hxF hUT).mp (hAbove _ hp)).1 hxU

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
