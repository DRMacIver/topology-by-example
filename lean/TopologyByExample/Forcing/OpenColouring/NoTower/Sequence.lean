/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.OpenColouring.NoTower.Fibres
import all TopologyByExample.Forcing.OpenColouring.NoTower.Basic
import TopologyByExample.Forcing.Combinatorics.DeltaSystem

/-!
# Choosing separated triples in an uncountable clique

At each stage choose the lexicographically least available triple with
first coordinate above the earlier last coordinates. The countable-fibre
bound supplies candidates and the definition yields a recursion in the model.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
It was split by Codex (OpenAI's AI model) under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NSVColouring

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem pureDelta0_ex_toDefinable3 {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P)
    (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ M) :
    Definable3 M (fun x y z =>
      ∃ B ∈ M, P (envCons B (envCons x (envCons y (envCons z (envOfList l)))))) := by
  obtain ⟨φ, _, hφ⟩ := hP
  refine ⟨(.ex (φ.reindex (fun | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 5 | n + 4 => 2 * n + 2))),
    envOfList l, envOfList_mem hl, fun ρ hρ => ?_⟩
  rw [realize_ex]
  refine exists_congr fun B => and_congr_right fun hBM => ?_
  rw [realize_reindex]
  have hcomp : envCons B (interleave ρ (envOfList l)) ∘
      (fun | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 5 | n + 4 => 2 * n + 2) =
      envCons B (envCons (ρ 0) (envCons (ρ 1) (envCons (ρ 2) (envOfList l)))) := by
    funext i; rcases i with _ | _ | _ | _ | n
    · rfl
    · exact interleave_even ρ (envOfList l) 0
    · exact interleave_even ρ (envOfList l) 1
    · exact interleave_even ρ (envOfList l) 2
    · exact interleave_odd ρ (envOfList l) n
  rw [hcomp]
  exact (hφ M TransitiveModel.trans _ fun i => by
    rcases i with _ | _ | _ | _ | n <;>
      [exact hBM; exact hρ 0; exact hρ 1; exact hρ 2; exact envOfList_mem hl n]).symm

/-- The lexicographic order on triples `((ξ, η), μ)`. -/
def TripleLexLt (t₁ t₂ : ZFSet.{u}) : Prop :=
  ∃ ξ₁ η₁ μ₁ ξ₂ η₂ μ₂,
    t₁ = ZFSet.pair (ZFSet.pair ξ₁ η₁) μ₁ ∧ t₂ = ZFSet.pair (ZFSet.pair ξ₂ η₂) μ₂ ∧
    (ξ₁ ∈ ξ₂ ∨ (ξ₁ = ξ₂ ∧ η₁ ∈ η₂) ∨ (ξ₁ = ξ₂ ∧ η₁ = η₂ ∧ μ₁ ∈ μ₂))

/-- One step of a recursion which builds an `ω₁`-sequence in `T_H`: the lexicographically least
triple `((ξ, η), μ)` in `T_H` whose `ξ` is above the supremum of the last ordinals of the earlier
triples. -/
def seqStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (T_H α r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  let B := ZFSet.sUnion (ZFSet.sep (fun μ => ∃ β ∈ α, ∃ t ∈ ran r, ZFSet.pair β t ∈ r ∧
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ) (aleph1In M))
  if h : ∃ t ∈ T_H, (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
      ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
        t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') → ¬ TripleLexLt t' t
  then Classical.choose h else ∅

private theorem exists_triple_above {A H : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A)
    (hHM : H ∈ M) (hHSub : H ⊆ ran (codeMap M A)) (hHUnc : ¬ IsCountableIn M H)
    (hHHom : ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair colouringBasis.{u} x y) :
    let T_H := ZFSet.sep (fun t => ∃ f ∈ H, ZFSet.pair t f ∈ codeMap M A) (triples M)
    T_H ∈ M ∧ ∀ γ ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      γ ∈ ξ ∧ ZFSet.pair (ZFSet.pair ξ η) μ ∈ T_H := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hMapM, hMapInj, _⟩ := codeMap_mem_and_inj hAM hATower
  let T_H := ZFSet.sep (fun t => ∃ f ∈ H, ZFSet.pair t f ∈ codeMap M A) (triples M)
  have hTHM : T_H ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ f ∈ ρ 1, ZFSet.pair (ρ 0) f ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD1 := hRaw.toDefinable1 (M := M) [H, codeMap M A] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      triples_mem
  have hTHUnc : ¬ IsCountableIn M T_H := by
    intro hC
    let Φ := ZFSet.sep (fun pr => ∃ t ∈ T_H, ∃ f ∈ H, pr = ZFSet.pair t f ∧ pr ∈ codeMap M A)
      (ZFSet.prod T_H H)
    have hΦM : Φ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ t ∈ ρ 1, ∃ f ∈ ρ 2, ρ 0 = ZFSet.pair t f ∧ ρ 0 ∈ ρ 3) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 2 5)))
      have hD1 := hRaw.toDefinable1 (M := M) [T_H, H, codeMap M A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hTHM hHM)
    refine hHUnc (isCountableIn_of_hasSurjectionIn hHM hTHM
      ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun t ht => ?_⟩, fun f hfH => ?_⟩ hC)
    · obtain ⟨_, f, hfH, htf⟩ := ZFSet.mem_sep.mp ht
      exact ⟨f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hfH⟩, t, ht, f, hfH, rfl, htf⟩,
        fun f' hf' => by
          obtain ⟨_, _, _, _, _, hEq, hMem⟩ := ZFSet.mem_sep.mp hf'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          exact (isFunction_of_isFunc hMapInj.1).2 t f' f hMem htf⟩
    · obtain ⟨t, htf⟩ := mem_ran.mp (hHSub hfH)
      have htTH : t ∈ T_H :=
        ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hMapInj.1.1 htf)).1, f, hfH, htf⟩
      exact ⟨t, htTH, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨htTH, hfH⟩, t, htTH, f, hfH,
        rfl, htf⟩⟩
  refine ⟨hTHM, fun γ hγ1 => ?_⟩
  by_contra hNo; push Not at hNo
  have hγs1 : insert γ γ ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 γ hγ1
  have hγsM : insert γ γ ∈ M := hT h1M hγs1
  let projξ := ZFSet.sep (fun pr => ∃ t ∈ T_H, ∃ ξ ∈ insert γ γ, pr = ZFSet.pair t ξ ∧
      ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ)
    (ZFSet.prod T_H (insert γ γ))
  have hProjM : projξ ∈ M := by
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 6 (oca_nsv_isTrip_pd 3 2 1 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [T_H, insert γ γ, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hTHM hγsM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff]
  have hProjFunc : ZFSet.IsFunc T_H (insert γ γ) projξ := by
    refine ⟨ZFSet.sep_subset, fun t ht => ?_⟩
    obtain ⟨ξ, hξ1, η, hη1, μ, hμ1, htEq, _, _⟩ := mem_triples.mp (ZFSet.mem_sep.mp ht).1
    have hξIn : ξ ∈ insert γ γ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ1)
          (isOrdinal_aleph1In.mem hξ1) with hlt | rfl | hgt
      · exact (hNo ξ hξ1 η hη1 μ hμ1 hlt (htEq ▸ ht)).elim
      · exact ZFSet.mem_insert _ _
      · exact ZFSet.mem_insert_of_mem _ hgt
    refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hξIn⟩, t, ht, ξ, hξIn, rfl,
      η, hη1, μ, hμ1, htEq⟩, fun ξ' hξ' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, _, _, _, _, htEq'⟩ := ZFSet.mem_sep.mp hξ'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨h01, _⟩ := ZFSet.pair_inj.mp (htEq.symm.trans htEq')
    exact (ZFSet.pair_inj.mp h01).1.symm
  obtain ⟨ξ, hξIn, hFibUnc⟩ := pigeonhole_uncountable_to_countable hTHM hγsM hProjM hTHUnc
    (isCountableIn_of_mem_aleph1In hγs1) hProjFunc
  have hξ1 : ξ ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hγs1 hξIn
  have hFibSub : ZFSet.sep (fun t => ZFSet.pair t ξ ∈ projξ) T_H ⊆
      ZFSet.sep (fun t => ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ apply (codeMap M A) t ∈ H)
        (triples M) := fun t ht => by
    obtain ⟨htTH, htp⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨_, _, _, _, _, hEq, η, hη1, μ, hμ1, htEq⟩ := ZFSet.mem_sep.mp htp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨htAll, f, hfH, htf⟩ := ZFSet.mem_sep.mp htTH
    exact ZFSet.mem_sep.mpr ⟨htAll, η, hη1, μ, hμ1, htEq,
      (apply_eq_of_mem (isFunction_of_isFunc hMapInj.1) htf).symm ▸ hfH⟩
  have hFibM : ZFSet.sep (fun t => ZFSet.pair t ξ ∈ projξ) T_H ∈ M := by
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [ξ, projξ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hT h1M hξ1
      · exact hProjM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hTHM
  exact hFibUnc (isCountableIn_of_subset hFibM
    (fibre_and_bounds_mem hAM hATower hHM hHSub hξ1).1 hFibSub
    (fibre_countable hAM hATower hHM hHSub hHHom hξ1))

private theorem seqStep_uniq_best {T_H B t₁ t₂ : ZFSet.{u}}
    (h1 : t₁ ∈ T_H ∧ (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        t₁ = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
      ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
        t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') → ¬ TripleLexLt t' t₁)
    (h2 : t₂ ∈ T_H ∧ (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        t₂ = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
      ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
        t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') → ¬ TripleLexLt t' t₂) :
    t₁ = t₂ := by
  obtain ⟨ht₁, ⟨ξ₁, hξ₁, η₁, hη₁, μ₁, hμ₁, rfl, hB₁⟩, hMin₁⟩ := h1
  obtain ⟨ht₂, ⟨ξ₂, hξ₂, η₂, hη₂, μ₂, hμ₂, rfl, hB₂⟩, hMin₂⟩ := h2
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hξ₁)
      (isOrdinal_aleph1In.mem hξ₂) with hlt | rfl | hgt
  · exact (hMin₂ _ ht₁ ⟨ξ₁, hξ₁, η₁, hη₁, μ₁, hμ₁, rfl, hB₁⟩
      ⟨ξ₁, η₁, μ₁, ξ₂, η₂, μ₂, rfl, rfl, Or.inl hlt⟩).elim
  · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hη₁)
        (isOrdinal_aleph1In.mem hη₂) with hlt | rfl | hgt
    · exact (hMin₂ _ ht₁ ⟨ξ₁, hξ₁, η₁, hη₁, μ₁, hμ₁, rfl, hB₁⟩
        ⟨ξ₁, η₁, μ₁, ξ₁, η₂, μ₂, rfl, rfl, Or.inr (Or.inl ⟨rfl, hlt⟩)⟩).elim
    · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hμ₁)
          (isOrdinal_aleph1In.mem hμ₂) with hlt | rfl | hgt
      · exact (hMin₂ _ ht₁ ⟨ξ₁, hξ₁, η₁, hη₁, μ₁, hμ₁, rfl, hB₁⟩
          ⟨ξ₁, η₁, μ₁, ξ₁, η₁, μ₂, rfl, rfl, Or.inr (Or.inr ⟨rfl, rfl, hlt⟩)⟩).elim
      · rfl
      · exact (hMin₁ _ ht₂ ⟨ξ₁, hξ₁, η₁, hη₁, μ₂, hμ₂, rfl, hB₂⟩
          ⟨ξ₁, η₁, μ₂, ξ₁, η₁, μ₁, rfl, rfl, Or.inr (Or.inr ⟨rfl, rfl, hgt⟩)⟩).elim
    · exact (hMin₁ _ ht₂ ⟨ξ₁, hξ₁, η₂, hη₂, μ₂, hμ₂, rfl, hB₂⟩
        ⟨ξ₁, η₂, μ₂, ξ₁, η₁, μ₁, rfl, rfl, Or.inr (Or.inl ⟨rfl, hgt⟩)⟩).elim
  · exact (hMin₁ _ ht₂ ⟨ξ₂, hξ₂, η₂, hη₂, μ₂, hμ₂, rfl, hB₂⟩
      ⟨ξ₂, η₂, μ₂, ξ₁, η₁, μ₁, rfl, rfl, Or.inl hgt⟩).elim

private theorem seqStep_def {T_H : ZFSet.{u}}
    (hTHM : T_H ∈ M) (hTHSub : T_H ⊆ triples M) :
    Definable3 M (fun α r y => y = seqStep M T_H α r) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hIsB : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 0, ∃ μ ∈ ρ 5, z ∈ μ ∧ ∃ β ∈ ρ 1, ∃ t ∈ ran (ρ 2), ZFSet.pair β t ∈ ρ 2 ∧
        ∃ ξ ∈ ρ 5, ∃ η ∈ ρ 5, ∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η) ∧
      (∀ μ ∈ ρ 5, (∃ β ∈ ρ 1, ∃ t ∈ ran (ρ 2), ZFSet.pair β t ∈ ρ 2 ∧
        ∃ ξ ∈ ρ 5, ∃ η ∈ ρ 5, ∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η) →
        ∀ z ∈ μ, z ∈ ρ 0)) :=
    (PureDelta0.ball 0 (PureDelta0.bex 6 ((PureDelta0.mem 1 0).and
      (PureDelta0.bex 3 (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and
        (PureDelta0.bex 9 (PureDelta0.bex 10 (oca_nsv_isTrip_pd 2 1 0 4))))))))).and
    (PureDelta0.ball 5 ((PureDelta0.bex 2 (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 1 0 5).and
      (PureDelta0.bex 8 (PureDelta0.bex 9 (oca_nsv_isTrip_pd 2 1 0 4)))))).imp
      (PureDelta0.ball 0 (PureDelta0.mem 0 2))))
  have hGt (tI bI w1I : ℕ) : PureDelta0 _ :=
    PureDelta0.bex w1I (PureDelta0.bex (w1I + 1) (PureDelta0.bex (w1I + 2)
      ((oca_nsv_isTrip_pd (tI + 3) 2 1 0).and (PureDelta0.mem (bI + 3) 2))))
  have hLex (t1I t2I w1I : ℕ) : PureDelta0 _ :=
    PureDelta0.bex w1I (PureDelta0.bex (w1I + 1) (PureDelta0.bex (w1I + 2)
    (PureDelta0.bex (w1I + 3) (PureDelta0.bex (w1I + 4) (PureDelta0.bex (w1I + 5)
      ((oca_nsv_isTrip_pd (t1I + 6) 5 4 3).and ((oca_nsv_isTrip_pd (t2I + 6) 2 1 0).and
        ((PureDelta0.mem 5 2).or
          (((PureDelta0.eq 5 2).and (PureDelta0.mem 4 1)).or
           ((PureDelta0.eq 5 2).and ((PureDelta0.eq 4 1).and (PureDelta0.mem 3 0))))))))))))
  have hBest (tI bI thI w1I : ℕ) : PureDelta0 _ :=
    (PureDelta0.mem tI thI).and ((hGt tI bI w1I).and
      (PureDelta0.ball thI ((hGt 0 (bI + 1) (w1I + 1)).imp (hLex 0 (tI + 1) (w1I + 1)).not)))
  have hInner : PureDelta0 _ :=
    hIsB.and ((hBest 3 0 4 5).or
      ((PureDelta0.ball 4 (hBest 0 1 5 6).not).and (PureDelta0.eq 3 6)))
  have hSpec := pureDelta0_ex_toDefinable3 (M := M) hInner [T_H, aleph1In M, ∅] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl
    · exact hTHM
    · exact h1M
    · exact TransitiveModel.empty_mem M)
  refine hSpec.of_iff fun ρ hρ => ?_
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
    oca_nsv_isTrip_iff]
  have hαM := hρ 0
  have hrM := hρ 1
  let B := ZFSet.sUnion (ZFSet.sep (fun μ => ∃ β ∈ ρ 0, ∃ t ∈ ran (ρ 1), ZFSet.pair β t ∈ ρ 1 ∧
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ) (aleph1In M))
  have hBM : B ∈ M := by
    have hRawB : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.bex 5 (PureDelta0.bex 6 (oca_nsv_isTrip_pd 2 1 0 4)))))
    have hDB := hRawB.toDefinable1 (M := M) [ρ 0, ρ 1, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable (hDB.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        oca_nsv_isTrip_iff]) h1M)
  have hIsBIff : ∀ B',
      ((∀ z ∈ B', ∃ μ ∈ aleph1In M, z ∈ μ ∧ ∃ β ∈ ρ 0, ∃ t ∈ ran (ρ 1), ZFSet.pair β t ∈ ρ 1 ∧
          ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ) ∧
       (∀ μ ∈ aleph1In M, (∃ β ∈ ρ 0, ∃ t ∈ ran (ρ 1), ZFSet.pair β t ∈ ρ 1 ∧
          ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ) →
          ∀ z ∈ μ, z ∈ B')) ↔ B' = B := fun B' => by
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_sUnion]; constructor
      · intro hz
        obtain ⟨μ, hμ1, hzμ, hRest⟩ := h1 z hz
        exact ⟨μ, ZFSet.mem_sep.mpr ⟨hμ1, hRest⟩, hzμ⟩
      · rintro ⟨μ, hμS, hzμ⟩
        obtain ⟨hμ1, hRest⟩ := ZFSet.mem_sep.mp hμS
        exact h2 μ hμ1 hRest z hzμ
    · rintro rfl; constructor
      · intro z hz
        obtain ⟨μ, hμS, hzμ⟩ := ZFSet.mem_sUnion.mp hz
        obtain ⟨hμ1, hRest⟩ := ZFSet.mem_sep.mp hμS
        exact ⟨μ, hμ1, hzμ, hRest⟩
      · intro μ hμ1 hRest z hzμ
        exact ZFSet.mem_sUnion.mpr ⟨μ, ZFSet.mem_sep.mpr ⟨hμ1, hRest⟩, hzμ⟩
  have hLexIff : ∀ t₁ ∈ T_H, ∀ t₂ ∈ T_H,
      (∃ ξ₁ ∈ aleph1In M, ∃ η₁ ∈ aleph1In M, ∃ μ₁ ∈ aleph1In M,
        ∃ ξ₂ ∈ aleph1In M, ∃ η₂ ∈ aleph1In M, ∃ μ₂ ∈ aleph1In M,
          t₁ = ZFSet.pair (ZFSet.pair ξ₁ η₁) μ₁ ∧ t₂ = ZFSet.pair (ZFSet.pair ξ₂ η₂) μ₂ ∧
          (ξ₁ ∈ ξ₂ ∨ (ξ₁ = ξ₂ ∧ η₁ ∈ η₂) ∨ (ξ₁ = ξ₂ ∧ η₁ = η₂ ∧ μ₁ ∈ μ₂))) ↔
      TripleLexLt t₁ t₂ := fun t₁ ht₁ t₂ ht₂ => by
    obtain ⟨ξ₁', hξ₁', η₁', hη₁', μ₁', hμ₁', ht₁Eq, _, _⟩ := mem_triples.mp (hTHSub ht₁)
    obtain ⟨ξ₂', hξ₂', η₂', hη₂', μ₂', hμ₂', ht₂Eq, _, _⟩ := mem_triples.mp (hTHSub ht₂)
    constructor
    · rintro ⟨ξ₁, _, η₁, _, μ₁, _, ξ₂, _, η₂, _, μ₂, _, h1, h2, hCmp⟩
      exact ⟨ξ₁, η₁, μ₁, ξ₂, η₂, μ₂, h1, h2, hCmp⟩
    · rintro ⟨ξ₁, η₁, μ₁, ξ₂, η₂, μ₂, h1, h2, hCmp⟩
      obtain ⟨h01, hμ1Eq⟩ := ZFSet.pair_inj.mp (ht₁Eq.symm.trans h1)
      obtain ⟨hξ1Eq, hη1Eq⟩ := ZFSet.pair_inj.mp h01
      obtain ⟨h02, hμ2Eq⟩ := ZFSet.pair_inj.mp (ht₂Eq.symm.trans h2)
      obtain ⟨hξ2Eq, hη2Eq⟩ := ZFSet.pair_inj.mp h02
      exact ⟨ξ₁, hξ1Eq ▸ hξ₁', η₁, hη1Eq ▸ hη₁', μ₁, hμ1Eq ▸ hμ₁',
        ξ₂, hξ2Eq ▸ hξ₂', η₂, hη2Eq ▸ hη₂', μ₂, hμ2Eq ▸ hμ₂', h1, h2, hCmp⟩
  have hBestIff : ∀ t,
      (t ∈ T_H ∧
        (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
        ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
          t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') →
          ¬ (∃ ξ₁ ∈ aleph1In M, ∃ η₁ ∈ aleph1In M, ∃ μ₁ ∈ aleph1In M,
            ∃ ξ₂ ∈ aleph1In M, ∃ η₂ ∈ aleph1In M, ∃ μ₂ ∈ aleph1In M,
              t' = ZFSet.pair (ZFSet.pair ξ₁ η₁) μ₁ ∧ t = ZFSet.pair (ZFSet.pair ξ₂ η₂) μ₂ ∧
              (ξ₁ ∈ ξ₂ ∨ (ξ₁ = ξ₂ ∧ η₁ ∈ η₂) ∨ (ξ₁ = ξ₂ ∧ η₁ = η₂ ∧ μ₁ ∈ μ₂)))) ↔
      (t ∈ T_H ∧ (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
        ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
          t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') → ¬ TripleLexLt t' t) := fun t =>
    and_congr_right fun htTH => and_congr_right fun _ =>
      forall_congr' fun t' => imp_congr_right fun ht'TH =>
        imp_congr_right fun _ => not_congr (hLexIff t' ht'TH t htTH)
  constructor
  · rintro ⟨B', _, hB'Eq, hCase⟩
    have hEqB : B' = B := (hIsBIff B').mp hB'Eq
    subst hEqB
    dsimp only [seqStep]
    rcases hCase with hB1 | ⟨hNo, hEq0⟩
    · have hB1' := (hBestIff (ρ 2)).mp hB1
      have hEx' : ∃ t ∈ T_H, (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
            t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
          ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
            t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') → ¬ TripleLexLt t' t :=
        ⟨ρ 2, hB1'⟩
      have hVal : (open Classical in
          if h : ∃ t ∈ T_H, (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
              t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
            ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
              t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') → ¬ TripleLexLt t' t
          then Classical.choose h else ∅) = Classical.choose hEx' := by
        classical exact dite_eq_left hEx'
      rw [hVal]
      exact seqStep_uniq_best hB1' (Classical.choose_spec hEx')
    · have hNotEx : ¬ ∃ t ∈ T_H, (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
            t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
          ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
            t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') → ¬ TripleLexLt t' t :=
        fun ⟨t, ht⟩ => hNo t ht.1 ((hBestIff t).mpr ht)
      have hVal : (open Classical in
          if h : ∃ t ∈ T_H, (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
              t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
            ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
              t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') → ¬ TripleLexLt t' t
          then Classical.choose h else ∅) = ∅ := by
        classical exact dite_eq_right hNotEx
      rw [hVal]; exact hEq0
  · intro hEq; refine ⟨B, hBM, (hIsBIff B).mpr rfl, ?_⟩
    dsimp only [seqStep] at hEq
    split_ifs at hEq with hEx'
    · exact Or.inl ((hBestIff (ρ 2)).mpr (hEq ▸ Classical.choose_spec hEx'))
    · exact Or.inr ⟨fun t _ hB' => hEx' ⟨t, (hBestIff t).mp hB'⟩, hEq⟩

private theorem exists_lex_min {T_H : ZFSet.{u}}
    (hExGt : ∀ γ ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      γ ∈ ξ ∧ ZFSet.pair (ZFSet.pair ξ η) μ ∈ T_H) :
    ∀ γ ∈ aleph1In M,
      ∃ t ∈ T_H, (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ γ ∈ ξ) ∧
        ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
          t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ γ ∈ ξ') → ¬ TripleLexLt t' t := by
  intro γ hγ1
  obtain ⟨ξ₀, hξ₀, η₀, hη₀, μ₀, hμ₀, hγξ₀, ht₀⟩ := hExGt γ hγ1
  let S₁ : Set Ordinal.{u} := { rk | ∃ ξ ∈ aleph1In M, rk = ξ.rank ∧ γ ∈ ξ ∧
    ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M, ZFSet.pair (ZFSet.pair ξ η) μ ∈ T_H }
  obtain ⟨ξ, hξ1, hξr, hγξ, η₁, hη₁, μ₁, hμ₁, ht₁⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S₁
      ⟨ξ₀.rank, ξ₀, hξ₀, rfl, hγξ₀, η₀, hη₀, μ₀, hμ₀, ht₀⟩
  let S₂ : Set Ordinal.{u} := { rk | ∃ η ∈ aleph1In M, rk = η.rank ∧
    ∃ μ ∈ aleph1In M, ZFSet.pair (ZFSet.pair ξ η) μ ∈ T_H }
  obtain ⟨η, hη1, hηr, μ₂, hμ₂, ht₂⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S₂
      ⟨η₁.rank, η₁, hη₁, rfl, μ₁, hμ₁, ht₁⟩
  let S₃ : Set Ordinal.{u} := { rk | ∃ μ ∈ aleph1In M, rk = μ.rank ∧
    ZFSet.pair (ZFSet.pair ξ η) μ ∈ T_H }
  obtain ⟨μ, hμ1, hμr, ht⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S₃ ⟨μ₂.rank, μ₂, hμ₂, rfl, ht₂⟩
  refine ⟨ZFSet.pair (ZFSet.pair ξ η) μ, ht, ⟨ξ, hξ1, η, hη1, μ, hμ1, rfl, hγξ⟩,
    fun t' ht' ⟨ξ', hξ', η', hη', μ', hμ', ht'Eq, hγξ'⟩ hLex => ?_⟩
  obtain ⟨a₁, b₁, c₁, a₂, b₂, c₂, hE1, hE2, hCmp⟩ := hLex
  obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (ht'Eq.symm.trans hE1)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
  obtain ⟨h02, rfl⟩ := ZFSet.pair_inj.mp hE2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h02
  rcases hCmp with hlt | ⟨rfl, hlt⟩ | ⟨rfl, rfl, hlt⟩
  · exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S₁
      ⟨ξ', hξ', rfl, hγξ', η', hη', μ', hμ', ht'Eq ▸ ht'⟩ (hξr ▸ ZFSet.rank_lt_of_mem hlt)
  · exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S₂
      ⟨η', hη', rfl, μ', hμ', ht'Eq ▸ ht'⟩ (hηr ▸ ZFSet.rank_lt_of_mem hlt)
  · exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S₃
      ⟨μ', hμ', rfl, ht'Eq ▸ ht'⟩ (hμr ▸ ZFSet.rank_lt_of_mem hlt)

/-- The recursion gives a sequence of separated triples whose codes belong to the clique. -/
theorem exists_separated_sequence {A H : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A)
    (hHM : H ∈ M) (hHSub : H ⊆ ran (codeMap M A)) (hHUnc : ¬ IsCountableIn M H)
    (hHHom : ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair colouringBasis.{u} x y) :
    let T_H := ZFSet.sep (fun t => ∃ f ∈ H, ZFSet.pair t f ∈ codeMap M A) (triples M)
    let seq := wfRecGraph (seqStep M T_H) (aleph1In M)
    seq ∈ M ∧ IsFunction seq ∧
    (∀ α ∈ aleph1In M, apply seq α = wfRec (seqStep M T_H) α) ∧
    (∀ α ∈ aleph1In M, wfRec (seqStep M T_H) α ∈ T_H ∧
      ∀ β ∈ α, ∀ ξβ ηβ μβ ξα ηα μα,
        wfRec (seqStep M T_H) β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ →
        wfRec (seqStep M T_H) α = ZFSet.pair (ZFSet.pair ξα ηα) μα → μβ ∈ ξα) ∧
    (∀ α ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ ∧
      tripleCode A ξ η μ ∈ H) ∧
    (∀ α ∈ aleph1In M, ∀ ξ η μ, apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ → α ⊆ ξ) := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨_, hMapInj, hMapApply⟩ := codeMap_mem_and_inj hAM hATower
  obtain ⟨hTHM, hExGt⟩ := exists_triple_above hAM hATower hHM hHSub hHUnc hHHom
  let T_H := ZFSet.sep (fun t => ∃ f ∈ H, ZFSet.pair t f ∈ codeMap M A) (triples M)
  have hLexMin := exists_lex_min (M := M) hExGt
  have hSeqStepM : ∀ α ∈ M, ∀ r ∈ M, seqStep M T_H α r ∈ M := fun α _ r _ => by
    dsimp only [seqStep]; split_ifs with h
    · exact hT hTHM (Classical.choose_spec h).1
    · exact TransitiveModel.empty_mem M
  have hSeqStepDef := seqStep_def (M := M) hTHM ZFSet.sep_subset
  let seq := wfRecGraph (seqStep M T_H) (aleph1In M)
  have hSeqM : seq ∈ M := wfRecGraph_mem hSeqStepM hSeqStepDef h1M
  have hSeqFn : IsFunction seq := ⟨fun p hp => by
    obtain ⟨α, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨α, wfRec (seqStep M T_H) α, rfl⟩,
    fun α y₁ y₂ h1 h2 => by
      obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2; obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact congrArg (wfRec (seqStep M T_H)) hEq⟩
  have hSeqApply : ∀ α ∈ aleph1In M, apply seq α = wfRec (seqStep M T_H) α := fun α hα =>
    apply_eq_of_mem hSeqFn (mem_wfRecGraph.mpr ⟨α, hα, rfl⟩)
  have hSeqProp : ∀ α ∈ aleph1In M,
      wfRec (seqStep M T_H) α ∈ T_H ∧
      ∀ β ∈ α, ∀ ξβ ηβ μβ ξα ηα μα,
        wfRec (seqStep M T_H) β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ →
        wfRec (seqStep M T_H) α = ZFSet.pair (ZFSet.pair ξα ηα) μα → μβ ∈ ξα := by
    intro α hα1
    refine ZFSet.mem_wf.induction
      (C := fun α => α ∈ aleph1In M → wfRec (seqStep M T_H) α ∈ T_H ∧
        ∀ β ∈ α, ∀ ξβ ηβ μβ ξα ηα μα,
          wfRec (seqStep M T_H) β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ →
          wfRec (seqStep M T_H) α = ZFSet.pair (ZFSet.pair ξα ηα) μα → μβ ∈ ξα)
      α (fun α ih hα1 => ?_) hα1
    rw [wfRec_eq]
    let r := wfRecGraph (seqStep M T_H) α
    have hαM : α ∈ M := hT h1M hα1
    have hrM : r ∈ M := wfRecGraph_mem hSeqStepM hSeqStepDef hαM
    let Sμ := ZFSet.sep (fun μ => ∃ β ∈ α, ∃ t ∈ ran r, ZFSet.pair β t ∈ r ∧
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ) (aleph1In M)
    have hSμM : Sμ ∈ M := by
      have hRaw : PureDelta0 _ :=
        PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.bex 5 (PureDelta0.bex 6 (oca_nsv_isTrip_pd 2 1 0 4)))))
      have hD1 := hRaw.toDefinable1 (M := M) [α, r, aleph1In M] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
          oca_nsv_isTrip_iff]) h1M
    have hSμCnt : IsCountableIn M Sμ := by
      let sur := ZFSet.sep (fun pr => ∃ β ∈ α, ∃ μ ∈ Sμ, pr = ZFSet.pair β μ ∧
          ∃ t ∈ ran r, ZFSet.pair β t ∈ r ∧
            ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ)
        (ZFSet.prod α Sμ)
      have hSurM : sur ∈ M := by
        have hRaw : PureDelta0 _ :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
              (PureDelta0.bex 7 (PureDelta0.bex 8 (oca_nsv_isTrip_pd 2 1 0 3)))))))
        have hD1 := hRaw.toDefinable1 (M := M) [α, Sμ, r, aleph1In M] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ,
            oca_nsv_isTrip_iff]) (TransitiveModel.prod_mem hαM hSμM)
      refine isCountableIn_of_hasSurjectionIn hSμM hαM ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun β hβα =>
          ?_⟩,
        fun μ hμ => ?_⟩ (isCountableIn_of_mem_aleph1In hα1)
      · have hβTH := (ih β hβα (isOrdinal_aleph1In.isTransitive _ hα1 hβα)).1
        obtain ⟨ξ, hξ, η, hη, μ, hμ1, htEq, _, _⟩ := mem_triples.mp (ZFSet.mem_sep.mp hβTH).1
        have hβt : ZFSet.pair β (wfRec (seqStep M T_H) β) ∈ r :=
          mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩
        have hμS : μ ∈ Sμ := ZFSet.mem_sep.mpr ⟨hμ1, β, hβα, _, mem_ran.mpr ⟨β, hβt⟩, hβt,
          ξ, hξ, η, hη, htEq⟩
        refine ⟨μ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβα, hμS⟩, β, hβα, μ, hμS, rfl,
          _, mem_ran.mpr ⟨β, hβt⟩, hβt, ξ, hξ, η, hη, htEq⟩, fun μ' hμ' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, _, _, hβt', _, _, _, _, ht'Eq⟩ := ZFSet.mem_sep.mp hμ'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        obtain ⟨_, _, hEqr⟩ := mem_wfRecGraph.mp hβt'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqr
        exact (ZFSet.pair_inj.mp (htEq.symm.trans ht'Eq)).2.symm
      · obtain ⟨_, β, hβα, t, htR, hβt, ξ, hξ, η, hη, htEq⟩ := ZFSet.mem_sep.mp hμ
        exact ⟨β, hβα, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβα, hμ⟩, β, hβα, μ, hμ, rfl,
          t, htR, hβt, ξ, hξ, η, hη, htEq⟩⟩
    have hB1 : ZFSet.sUnion Sμ ∈ aleph1In M := by
      obtain ⟨γ, hγ1, hγB⟩ := exists_bound_of_isCountableIn_aleph1 hSμM ZFSet.sep_subset hSμCnt
      have hOrdU : ZFSet.IsOrdinal (ZFSet.sUnion Sμ) := by
        rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
        refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
        · obtain ⟨μ, hμS, hxμ⟩ := ZFSet.mem_sUnion.mp hx
          exact ZFSet.mem_sUnion.mpr ⟨μ, hμS,
            (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hμS).1).isTransitive _ hxμ hy⟩
        · obtain ⟨μ, hμS, hxμ⟩ := ZFSet.mem_sUnion.mp hx
          exact (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hμS).1).mem hxμ
      rcases ZFSet.IsOrdinal.mem_trichotomous hOrdU (isOrdinal_aleph1In.mem
        hγ1) with hlt | rfl | hgt
      · exact isOrdinal_aleph1In.isTransitive _ hγ1 hlt
      · exact hγ1
      · obtain ⟨μ, hμS, hγμ⟩ := ZFSet.mem_sUnion.mp hgt
        exact (ZFSet.mem_irrefl γ ((isOrdinal_aleph1In.mem hγ1).isTransitive _
            (hγB μ hμS) hγμ)).elim
    have hEx' := hLexMin (ZFSet.sUnion Sμ) hB1
    dsimp only [seqStep]
    have hVal : (open Classical in
      if h : ∃ t ∈ T_H, (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ZFSet.sUnion Sμ ∈ ξ) ∧
        ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
          t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ ZFSet.sUnion Sμ ∈ ξ') → ¬ TripleLexLt t' t
      then Classical.choose h else ∅) = Classical.choose hEx' := by
      classical exact dite_eq_left hEx'
    rw [hVal]
    obtain ⟨htTH, ⟨ξα, hξα1, _, _, _, _, htαEq, hBξ⟩, _⟩ := Classical.choose_spec hEx'
    refine ⟨htTH, fun β hβα ξβ ηβ μβ ξα' ηα' μα' hβEq hαEq => ?_⟩
    obtain ⟨h01, _⟩ := ZFSet.pair_inj.mp (htαEq.symm.trans hαEq)
    have hξEq := (ZFSet.pair_inj.mp h01).1
    subst hξEq
    have hβTH := (ih β hβα (isOrdinal_aleph1In.isTransitive _ hα1 hβα)).1
    obtain ⟨ξβ', hξβ1, ηβ', hηβ1, μβ', hμβ1, hβEq', _, _⟩ :=
        mem_triples.mp (ZFSet.mem_sep.mp hβTH).1
    obtain ⟨h0b, rfl⟩ := ZFSet.pair_inj.mp (hβEq.symm.trans hβEq')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0b
    have hβt : ZFSet.pair β (wfRec (seqStep M T_H) β) ∈ r :=
        mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩
    have hμβS : μβ ∈ Sμ := ZFSet.mem_sep.mpr ⟨hμβ1, β, hβα, _, mem_ran.mpr ⟨β, hβt⟩, hβt,
      ξβ, hξβ1, ηβ, hηβ1, hβEq⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hμβ1)
        (isOrdinal_aleph1In.mem hB1) with hlt | rfl | hgt
    · exact (isOrdinal_aleph1In.mem hξα1).isTransitive _ hBξ hlt
    · exact hBξ
    · exact (ZFSet.mem_irrefl (ZFSet.sUnion Sμ) (ZFSet.mem_sUnion.mpr ⟨μβ, hμβS, hgt⟩)).elim
  have hSeqCoords : ∀ α ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ ∧
      tripleCode A ξ η μ ∈ H := fun α hα => by
    obtain ⟨htAll, f, hfH, htf⟩ := ZFSet.mem_sep.mp (hSeqProp α hα).1
    obtain ⟨ξ, hξ, η, hη, μ, hμ, htEq, h1, h2⟩ := mem_triples.mp htAll
    refine ⟨ξ, hξ, η, hη, μ, hμ, (hSeqApply α hα).trans htEq, h1, h2, ?_⟩
    have hfEq : f = tripleCode A ξ η μ :=
      (apply_eq_of_mem (isFunction_of_isFunc hMapInj.1) htf).symm.trans
        (htEq ▸ hMapApply ξ hξ η hη μ hμ h1 h2)
    exact hfEq ▸ hfH
  have hSeqLe : ∀ α ∈ aleph1In M, ∀ ξ η μ, apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ →
      α ⊆ ξ := fun α hα1 =>
    ZFSet.mem_wf.induction
      (C := fun α => α ∈ aleph1In M → ∀ ξ η μ, apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ → α ⊆ ξ)
      α (fun α ih hα1 ξ η μ hαEq β hβα => by
        have hβ1 : β ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hα1 hβα
        obtain ⟨ξβ, hξβ1, ηβ, hηβ1, μβ, hμβ1, hβEq, h1β, h2β, _⟩ := hSeqCoords β hβ1
        have hβSub : β ⊆ ξβ := ih β hβα hβ1 ξβ ηβ μβ hβEq
        have hμβξ : μβ ∈ ξ := (hSeqProp α hα1).2 β hβα ξβ ηβ μβ ξ η μ
          ((hSeqApply β hβ1).symm.trans hβEq) ((hSeqApply α hα1).symm.trans hαEq)
        obtain ⟨ξ', hξ', _, _, _, _, hEq', _, _, _⟩ := hSeqCoords α hα1
        have hξ1 : ξ ∈ aleph1In M :=
            (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (hαEq.symm.trans hEq')).1).1 ▸ hξ'
        have hξβξ : ξβ ∈ ξ := (isOrdinal_aleph1In.mem hξ1).isTransitive _ hμβξ
          ((isOrdinal_aleph1In.mem hμβ1).isTransitive _ h2β h1β)
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hβ1)
            (isOrdinal_aleph1In.mem hξβ1) with hlt | rfl | hgt
        · exact (isOrdinal_aleph1In.mem hξ1).isTransitive _ hξβξ hlt
        · exact hξβξ
        · exact (ZFSet.mem_irrefl ξβ (hβSub hgt)).elim) hα1
  exact ⟨hSeqM, hSeqFn, hSeqApply, hSeqProp, hSeqCoords, hSeqLe⟩

end TopologyByExample.Forcing.NSVColouring
