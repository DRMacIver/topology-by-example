/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSubsets
public import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.Examples.MartinAxiomConsequences
public import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.Iteration.SequenceIterands
public import TopologyByExample.Forcing.Iteration.SequenceNames
public import TopologyByExample.Forcing.Iteration.SmallFamilies
public import TopologyByExample.Forcing.Proper.AlephTwoChain
public import TopologyByExample.Forcing.Proper.Laver

/-!
# Names for Laver forcing in an extension

Let `P` be a poset of `M` with greatest element `∅`. We define from `P` and its order two `P`-names
in `M`, for the set of Laver trees of the extension by `P` and for their order. Every Laver tree of
the extension is the value of a nice name, and forcing of the relevant statements on nice names is
expressed inside `M`.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing

universe u

/-! ## Names for the iterand -/

section

/-- Precomputed map `(t, m) ↦ check ∅ (restrict t m)` for `t ∈ finSeqs ω, m ∈ dom t`. -/
noncomputable def finSeqsRestrCkMap (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun z => ∃ tm ∈ ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u},
    ∃ c ∈ finSeqsCkImg M, z = ZFSet.pair tm c ∧
      ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, tm = ZFSet.pair t m ∧ m ∈ dom t ∧
        ∃ r ∈ finSeqs ZFSet.omega.{u}, r = restrict t m ∧ ZFSet.pair r c ∈ finSeqsCkMap M)
    (ZFSet.prod (ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u}) (finSeqsCkImg M))

theorem finSeqsRestrCkMap_mem (M : Set ZFSet.{u}) [TransitiveModel M] :
    finSeqsRestrCkMap M ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hFSW : ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u} ∈ M :=
    TransitiveModel.prod_mem hFS hW
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=z, 1=FS×ω, 2=CkImg, 3=FS, 4=ω, 5=CkMap`
      ∃ tm ∈ ρ 1, ∃ c ∈ ρ 2, ρ 0 = ZFSet.pair tm c ∧
        ∃ t ∈ ρ 3, ∃ m ∈ ρ 4, tm = ZFSet.pair t m ∧ m ∈ dom t ∧
          ∃ r ∈ ρ 3, r = restrict t m ∧ ZFSet.pair r c ∈ ρ 5) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
        ((PureDelta0.mem_dom 0 1).and (PureDelta0.bex 7
          ((pureDelta0_isRestrict 0 2 1).and (PureDelta0.pair_mem 0 3 10)))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u},
    finSeqsCkImg M, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, finSeqsCkMap M] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hFSW
      · exact finSeqsCkImg_mem M
      · exact hFS
      · exact hW
      · exact finSeqsCkMap_mem M
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    (TransitiveModel.prod_mem hFSW (finSeqsCkImg_mem M))

theorem pair_mem_finSeqsRestrCkMap {M : Set ZFSet.{u}} [TransitiveModel M]
    {t m c : ZFSet.{u}} :
    ZFSet.pair (ZFSet.pair t m) c ∈ finSeqsRestrCkMap M ↔
      t ∈ finSeqs ZFSet.omega.{u} ∧ m ∈ dom t ∧ c = check (∅ : ZFSet.{u}) (restrict t m) := by
  simp only [finSeqsRestrCkMap, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, tm, _, c', _, hEq, t', ht', m', _, htm, hmt, r, _, rfl, hrc⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp htm
    exact ⟨ht', hmt, (pair_mem_finSeqsCkMap.mp hrc).2⟩
  · rintro ⟨ht, hmt, rfl⟩
    have hmW : m ∈ ZFSet.omega.{u} :=
      isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega ht) hmt
    have hO := isOrdinal_omega.mem (finSeqs_dom_mem_omega ht)
    have hrFS : restrict t m ∈ finSeqs ZFSet.omega.{u} :=
      restrict_mem_finSeqs ht (fun _ hx => hO.isTransitive _ hmt hx) hmW
    have hcImg : check (∅ : ZFSet.{u}) (restrict t m) ∈ finSeqsCkImg M :=
      mem_finSeqsCkImg.mpr ⟨_, hrFS, rfl⟩
    exact ⟨⟨⟨ht, hmW⟩, hcImg⟩, ZFSet.pair t m, ZFSet.pair_mem_prod.mpr ⟨ht, hmW⟩, _, hcImg, rfl,
      t, ht, m, hmW, rfl, hmt, restrict t m, hrFS, rfl, pair_mem_finSeqsCkMap.mpr ⟨hrFS, rfl⟩⟩

/-- Precomputed map `(t, k) ↦ check ∅ (snoc t k)` for `t ∈ finSeqs ω, k ∈ ω`. -/
noncomputable def finSeqsSnocCkMap (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun z => ∃ tk ∈ ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u},
    ∃ c ∈ finSeqsCkImg M, z = ZFSet.pair tk c ∧
      ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, tk = ZFSet.pair t k ∧
        ∃ u ∈ finSeqs ZFSet.omega.{u}, u = snoc t k ∧ ZFSet.pair u c ∈ finSeqsCkMap M)
    (ZFSet.prod (ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u}) (finSeqsCkImg M))

theorem finSeqsSnocCkMap_mem (M : Set ZFSet.{u}) [TransitiveModel M] :
    finSeqsSnocCkMap M ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hFSW : ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u} ∈ M :=
    TransitiveModel.prod_mem hFS hW
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ tk ∈ ρ 1, ∃ c ∈ ρ 2, ρ 0 = ZFSet.pair tk c ∧
        ∃ t ∈ ρ 3, ∃ k ∈ ρ 4, tk = ZFSet.pair t k ∧
          ∃ u ∈ ρ 3, (∃ d ∈ ρ 4, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
            (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
            ZFSet.pair u c ∈ ρ 5) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
        (PureDelta0.bex 7 ((pureDelta0_isSnoc 9 2 1 0).and (PureDelta0.pair_mem 0 3 10))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u},
    finSeqsCkImg M, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, finSeqsCkMap M] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hFSW
      · exact finSeqsCkImg_mem M
      · exact hFS
      · exact hW
      · exact finSeqsCkMap_mem M
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem hFSW (finSeqsCkImg_mem M))
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  exact exists_congr fun tk => and_congr_right fun _ => exists_congr fun c =>
    and_congr_right fun _ => and_congr_right fun _ => exists_congr fun t =>
    and_congr_right fun ht => exists_congr fun k => and_congr_right fun _ =>
    and_congr_right fun _ => exists_congr fun u => and_congr_right fun _ =>
    and_congr (isSnoc_iff_pureDelta0 ht) Iff.rfl

theorem pair_mem_finSeqsSnocCkMap {M : Set ZFSet.{u}} [TransitiveModel M]
    {t k c : ZFSet.{u}} :
    ZFSet.pair (ZFSet.pair t k) c ∈ finSeqsSnocCkMap M ↔
      t ∈ finSeqs ZFSet.omega.{u} ∧ k ∈ ZFSet.omega.{u} ∧ c = check (∅ : ZFSet.{u}) (snoc t k) := by
  simp only [finSeqsSnocCkMap, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, tk, _, c', _, hEq, t', ht', k', hk', htk, u, _, rfl, huc⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp htk
    exact ⟨ht', hk', (pair_mem_finSeqsCkMap.mp huc).2⟩
  · rintro ⟨ht, hk, rfl⟩
    have huFS := snoc_mem_finSeqs ht hk
    have hcImg : check (∅ : ZFSet.{u}) (snoc t k) ∈ finSeqsCkImg M :=
      mem_finSeqsCkImg.mpr ⟨_, huFS, rfl⟩
    exact ⟨⟨⟨ht, hk⟩, hcImg⟩, ZFSet.pair t k, ZFSet.pair_mem_prod.mpr ⟨ht, hk⟩, _, hcImg, rfl,
      t, ht, k, hk, rfl, snoc t k, huFS, rfl, pair_mem_finSeqsCkMap.mpr ⟨huFS, rfl⟩⟩

/-- `LaverForcedIn P le p τ c`: `p` forces `c ∈ τ` for a nice name `τ ⊆ finSeqsCkImg × P`. -/
def LaverForcedIn (P le p τ c : ZFSet.{u}) : Prop :=
  ∀ r ∈ P, ZFSet.pair r p ∈ le →
    ∃ u ∈ P, ZFSet.pair u r ∈ le ∧ ∃ q ∈ P, ZFSet.pair u q ∈ le ∧ ZFSet.pair c q ∈ τ

/-- `LaverForcesStem M P le w τ s`: `w` forces `s` to be the stem of the Laver tree `val G τ`. -/
def LaverForcesStem (M : Set ZFSet.{u}) [TransitiveModel M] (P le w τ s : ZFSet.{u}) : Prop :=
  (∃ c ∈ finSeqsCkImg M, ZFSet.pair s c ∈ finSeqsCkMap M ∧ LaverForcedIn P le w τ c) ∧
  (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ c ∈ finSeqsCkImg M, ZFSet.pair t c ∈ finSeqsCkMap M →
    ∀ u ∈ P, ZFSet.pair u w ∈ le →
      (∃ q ∈ P, ZFSet.pair u q ∈ le ∧ ZFSet.pair c q ∈ τ) → t ⊆ s ∨ s ⊆ t) ∧
  (∀ t ∈ finSeqs ZFSet.omega.{u}, s ⊆ t → ∀ c ∈ finSeqsCkImg M, ZFSet.pair t c ∈ finSeqsCkMap M →
    ∀ r ∈ P, ZFSet.pair r w ∈ le →
      (∃ q ∈ P, ZFSet.pair r q ∈ le ∧ ZFSet.pair c q ∈ τ) →
      ∀ N ∈ ZFSet.omega.{u}, ∃ u ∈ P, ZFSet.pair u r ∈ le ∧
        ∃ k ∈ ZFSet.omega.{u}, N ∈ k ∧
          ∃ c' ∈ finSeqsCkImg M, ZFSet.pair (ZFSet.pair t k) c' ∈ finSeqsSnocCkMap M ∧
            ∃ q' ∈ P, ZFSet.pair u q' ∈ le ∧ ZFSet.pair c' q' ∈ τ)

/-- `LaverForcesTree M P le p τ`: `p` forces `val G τ` to be a Laver tree (for nice `τ`). -/
def LaverForcesTree (M : Set ZFSet.{u}) [TransitiveModel M] (P le p τ : ZFSet.{u}) : Prop :=
  (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ c ∈ finSeqsCkImg M, ZFSet.pair t c ∈ finSeqsCkMap M →
    ∀ m ∈ dom t, ∀ c' ∈ finSeqsCkImg M, ZFSet.pair (ZFSet.pair t m) c' ∈ finSeqsRestrCkMap M →
      ∀ r ∈ P, ZFSet.pair r p ∈ le →
        (∃ q ∈ P, ZFSet.pair r q ∈ le ∧ ZFSet.pair c q ∈ τ) →
        ∃ u ∈ P, ZFSet.pair u r ∈ le ∧ ∃ q' ∈ P, ZFSet.pair u q' ∈ le ∧ ZFSet.pair c' q' ∈ τ) ∧
  (∀ r ∈ P, ZFSet.pair r p ∈ le →
    ∃ w ∈ P, ZFSet.pair w r ∈ le ∧ ∃ s ∈ finSeqs ZFSet.omega.{u}, LaverForcesStem M P le w τ s)

/-- `LaverForcesSub M P le p τ₁ τ₂`: `p` forces `val G τ₁ ⊆ val G τ₂` (for nice `τ₁, τ₂`). -/
def LaverForcesSub (M : Set ZFSet.{u}) [TransitiveModel M] (P le p τ₁ τ₂ : ZFSet.{u}) : Prop :=
  ∀ c ∈ finSeqsCkImg M, ∀ r ∈ P, ZFSet.pair r p ∈ le →
    (∃ q ∈ P, ZFSet.pair r q ∈ le ∧ ZFSet.pair c q ∈ τ₁) →
    ∃ u ∈ P, ZFSet.pair u r ∈ le ∧ ∃ q' ∈ P, ZFSet.pair u q' ∈ le ∧ ZFSet.pair c q' ∈ τ₂

private theorem pureDelta0_laverForcedIn (pIdx leIdx condIdx τIdx cIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      LaverForcedIn (ρ pIdx) (ρ leIdx) (ρ condIdx) (ρ τIdx) (ρ cIdx)) :=
  PureDelta0.ball pIdx ((PureDelta0.pair_mem 0 (condIdx + 1) (leIdx + 1)).imp
    (PureDelta0.bex (pIdx + 1) ((PureDelta0.pair_mem 0 1 (leIdx + 2)).and
      (PureDelta0.bex (pIdx + 2) ((PureDelta0.pair_mem 1 0 (leIdx + 3)).and
        (PureDelta0.pair_mem (cIdx + 3) 0 (τIdx + 3)))))))

theorem definable_laverForcesStem (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ => LaverForcesStem M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hFSW : ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u} ∈ M :=
    TransitiveModel.prod_mem hFS hW
  -- Indices: `0=P, 1=le, 2=w, 3=τ, 4=s, 5=FS, 6=ω, 7=CkImg, 8=CkMap, 9=FS×ω, 10=SnocCkMap`
  have hPart1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c ∈ ρ 7, ZFSet.pair (ρ 4) c ∈ ρ 8 ∧ LaverForcedIn (ρ 0) (ρ 1) (ρ 2) (ρ 3) c) :=
    PureDelta0.bex 7 ((PureDelta0.pair_mem 5 0 9).and (pureDelta0_laverForcedIn 1 2 3 4 0))
  have hPart2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ t ∈ ρ 5, ∀ c ∈ ρ 7, ZFSet.pair t c ∈ ρ 8 → ∀ u ∈ ρ 0, ZFSet.pair u (ρ 2) ∈ ρ 1 →
        (∃ q ∈ ρ 0, ZFSet.pair u q ∈ ρ 1 ∧ ZFSet.pair c q ∈ ρ 3) → t ⊆ ρ 4 ∨ ρ 4 ⊆ t) :=
    PureDelta0.ball 5 (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 10).imp
      (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 5 4).imp
        ((PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.pair_mem 2 0 7))).imp
          ((PureDelta0.subset 2 7).or (PureDelta0.subset 7 2)))))))
  have hPart3 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ t ∈ ρ 5, ρ 4 ⊆ t → ∀ c ∈ ρ 7, ZFSet.pair t c ∈ ρ 8 →
        ∀ r ∈ ρ 0, ZFSet.pair r (ρ 2) ∈ ρ 1 →
          (∃ q ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧ ZFSet.pair c q ∈ ρ 3) →
          ∀ N ∈ ρ 6, ∃ u ∈ ρ 0, ZFSet.pair u r ∈ ρ 1 ∧ ∃ k ∈ ρ 6, N ∈ k ∧
            ∃ tk ∈ ρ 9, tk = ZFSet.pair t k ∧ ∃ c' ∈ ρ 7, ZFSet.pair tk c' ∈ ρ 10 ∧
              ∃ q' ∈ ρ 0, ZFSet.pair u q' ∈ ρ 1 ∧ ZFSet.pair c' q' ∈ ρ 3) :=
    PureDelta0.ball 5 ((PureDelta0.subset 5 0).imp (PureDelta0.ball 8
      ((PureDelta0.pair_mem 1 0 10).imp (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 5 4).imp
        ((PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.pair_mem 2 0 7))).imp
          (PureDelta0.ball 9 (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 2 6).and
            (PureDelta0.bex 11 ((PureDelta0.mem 2 0).and
              (PureDelta0.bex 15 ((PureDelta0.isPair 6 1 0).and
                (PureDelta0.bex 14 ((PureDelta0.pair_mem 1 0 18).and
                  (PureDelta0.bex 8 ((PureDelta0.pair_mem 4 0 10).and
                    (PureDelta0.pair_mem 1 0 12))))))))))))))))))
  have hRaw := hPart1.and (hPart2.and hPart3)
  let rot : ℕ → ℕ
    | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 0 | n => n
  have h0 := hRaw.toDefinablePred (M := M)
  have h1 := (h0.reindex rot).spec hFS
  have h2 := (h1.reindex rot).spec hW
  have h3 := (h2.reindex rot).spec (finSeqsCkImg_mem M)
  have h4 := (h3.reindex rot).spec (finSeqsCkMap_mem M)
  have h5 := (h4.reindex rot).spec hFSW
  have h6 := (h5.reindex rot).spec (finSeqsSnocCkMap_mem M)
  refine h6.of_iff fun ρ _ => ?_
  simp only [LaverForcesStem, Function.comp_apply, envCons_zero, envCons_succ, rot]
  refine and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun t => imp_congr_right fun ht => imp_congr_right fun _ =>
    forall_congr' fun c => imp_congr_right fun _ => imp_congr_right fun _ =>
    forall_congr' fun r => imp_congr_right fun _ => imp_congr_right fun _ =>
    imp_congr_right fun _ => forall_congr' fun N => imp_congr_right fun _ =>
    exists_congr fun u => and_congr_right fun _ => and_congr_right fun _ =>
    exists_congr fun k => and_congr_right fun hk => and_congr_right fun _ =>
    ⟨fun ⟨tk, _, hEq, rest⟩ => hEq ▸ rest,
      fun rest => ⟨ZFSet.pair t k, ZFSet.pair_mem_prod.mpr ⟨ht, hk⟩, rfl, rest⟩⟩

private theorem definable_laverForcesTree (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ => LaverForcesTree M (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hFSW : ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u} ∈ M :=
    TransitiveModel.prod_mem hFS hW
  -- Part 1: prefix closure (`0=P, 1=le, 2=p, 3=τ, 4=FS, 5=CkImg, 6=CkMap, 7=FS×ω, 8=RestrCkMap`).
  have hPrefRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ t ∈ ρ 4, ∀ c ∈ ρ 5, ZFSet.pair t c ∈ ρ 6 → ∀ m ∈ dom t,
        ∀ tm ∈ ρ 7, tm = ZFSet.pair t m → ∀ c' ∈ ρ 5, ZFSet.pair tm c' ∈ ρ 8 →
          ∀ r ∈ ρ 0, ZFSet.pair r (ρ 2) ∈ ρ 1 →
            (∃ q ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧ ZFSet.pair c q ∈ ρ 3) →
            ∃ u ∈ ρ 0, ZFSet.pair u r ∈ ρ 1 ∧ ∃ q' ∈ ρ 0, ZFSet.pair u q' ∈ ρ 1 ∧
              ZFSet.pair c' q' ∈ ρ 3) :=
    PureDelta0.ball 4 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 8).imp
      (PureDelta0.ball_dom 1 (PureDelta0.ball 10 ((PureDelta0.isPair 3 1 0).imp
        (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 13).imp
          (PureDelta0.ball 5 ((PureDelta0.pair_mem 0 8 7).imp
            ((PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and
              (PureDelta0.pair_mem 5 0 10))).imp
              (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 1 8).and
                (PureDelta0.bex 7 ((PureDelta0.pair_mem 1 0 9).and
                  (PureDelta0.pair_mem 3 0 11)))))))))))))))
  let rot : ℕ → ℕ
    | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 0 | n => n
  have hPrefDef : DefinablePred M (fun ρ =>
      ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ c ∈ finSeqsCkImg M, ZFSet.pair t c ∈ finSeqsCkMap M →
        ∀ m ∈ dom t, ∀ c' ∈ finSeqsCkImg M, ZFSet.pair (ZFSet.pair t m) c' ∈ finSeqsRestrCkMap M →
          ∀ r ∈ ρ 0, ZFSet.pair r (ρ 2) ∈ ρ 1 →
            (∃ q ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧ ZFSet.pair c q ∈ ρ 3) →
            ∃ u ∈ ρ 0, ZFSet.pair u r ∈ ρ 1 ∧ ∃ q' ∈ ρ 0, ZFSet.pair u q' ∈ ρ 1 ∧
              ZFSet.pair c' q' ∈ ρ 3) := by
    have h0 := hPrefRaw.toDefinablePred (M := M)
    have h1 := (h0.reindex rot).spec hFS
    have h2 := (h1.reindex rot).spec (finSeqsCkImg_mem M)
    have h3 := (h2.reindex rot).spec (finSeqsCkMap_mem M)
    have h4 := (h3.reindex rot).spec hFSW
    have h5 := (h4.reindex rot).spec (finSeqsRestrCkMap_mem M)
    refine h5.of_iff fun ρ _ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ, rot]
    refine forall_congr' fun t => imp_congr_right fun ht => forall_congr' fun c =>
      imp_congr_right fun _ => imp_congr_right fun _ => forall_congr' fun m =>
      imp_congr_right fun hm => ?_
    have hmW : m ∈ ZFSet.omega.{u} :=
      isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega ht) hm
    exact ⟨fun h c' hc' hrc =>
        h (ZFSet.pair t m) (ZFSet.pair_mem_prod.mpr ⟨ht, hmW⟩) rfl c' hc' hrc,
      fun h tm _ hEq c' hc' hrc => h c' hc' (hEq ▸ hrc)⟩
  -- Part 2: dense existence of a stem (`0=P, 1=le, 2=p, 3=τ`).
  have hStemDef : DefinablePred M (fun ρ =>
      ∀ r ∈ ρ 0, ZFSet.pair r (ρ 2) ∈ ρ 1 →
        ∃ w ∈ ρ 0, ZFSet.pair w r ∈ ρ 1 ∧
          ∃ s ∈ finSeqs ZFSet.omega.{u}, LaverForcesStem M (ρ 0) (ρ 1) w (ρ 3) s) :=
    (DefinablePred.ball hTrans 0
      ((PureDelta0.pair_mem 0 3 2).toPureFormula.toDefinablePred.imp
        (DefinablePred.bex hTrans 1
          ((PureDelta0.pair_mem 0 1 3).toPureFormula.toDefinablePred.and
            (DefinablePred.bex_const hTrans hFS
              ((definable_laverForcesStem M).reindex
                (fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 6 | _ => 0))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact (hPrefDef.and hStemDef).of_iff fun _ _ => Iff.rfl

private theorem definable_laverForcesSub (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ => LaverForcesSub M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=CkImg, 1=P, 2=le, 3=p, 4=τ₁, 5=τ₂`
      ∀ c ∈ ρ 0, ∀ r ∈ ρ 1, ZFSet.pair r (ρ 3) ∈ ρ 2 →
        (∃ q ∈ ρ 1, ZFSet.pair r q ∈ ρ 2 ∧ ZFSet.pair c q ∈ ρ 4) →
        ∃ u ∈ ρ 1, ZFSet.pair u r ∈ ρ 2 ∧ ∃ q' ∈ ρ 1, ZFSet.pair u q' ∈ ρ 2 ∧
          ZFSet.pair c q' ∈ ρ 5) :=
    PureDelta0.ball 0 (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 5 4).imp
      ((PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.pair_mem 2 0 7))).imp
        (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 5).and
          (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.pair_mem 3 0 9))))))))
  exact (hRaw.toDefinablePred.spec (finSeqsCkImg_mem M)).of_iff fun _ _ => by
    simp only [LaverForcesSub, envCons_zero, envCons_succ]

/-- The name for the set of Laver trees of the extension by `(P, le)`, where `P` has top element
`∅`. -/
noncomputable def laverStageQP (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun z => ∃ τ ∈ laverNiceB M P le, ∃ p ∈ P,
    z = ZFSet.pair τ p ∧ LaverForcesTree M P le p τ) (ZFSet.prod (laverNiceB M P le) P)

/-- A set which contains `opairName ∅ τ₁ τ₂` for all `τ₁, τ₂ ∈ B`. -/
noncomputable def opairNameAmbient (M : Set ZFSet.{u}) [TransitiveModel M]
    (B : ZFSet.{u}) : ZFSet.{u} :=
  let s0 : ZFSet.{u} := {∅}
  TransitiveModel.powersetIn M (ZFSet.prod (TransitiveModel.powersetIn M (ZFSet.prod B s0)) s0)

theorem opairNameAmbient_mem {M : Set ZFSet.{u}} [TransitiveModel M] {B : ZFSet.{u}}
    (hBM : B ∈ M) : opairNameAmbient M B ∈ M := by
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hs0M : ({∅} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  exact TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hBM hs0M)) hs0M)

theorem opairName_mem_ambient {M : Set ZFSet.{u}} [TransitiveModel M]
    {B τ₁ τ₂ : ZFSet.{u}} (hBM : B ∈ M) (h1 : τ₁ ∈ B) (h2 : τ₂ ∈ B) :
    opairName (∅ : ZFSet.{u}) τ₁ τ₂ ∈ opairNameAmbient M B := by
  have hTrans := TransitiveModel.trans (M := M)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hs0M : ({∅} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  have h1M := hTrans hBM h1; have h2M := hTrans hBM h2
  have hu1 : upairName ∅ τ₁ τ₁ ∈ TransitiveModel.powersetIn M (ZFSet.prod B {∅}) :=
    (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hBM hs0M)).mpr
      ⟨TransitiveModel.upair_mem (TransitiveModel.pair_mem h1M h0M)
        (TransitiveModel.pair_mem h1M h0M),
        fun z hz => by
          rcases ZFSet.mem_pair.mp hz with rfl | rfl <;>
            exact ZFSet.pair_mem_prod.mpr ⟨h1, ZFSet.mem_singleton.mpr rfl⟩⟩
  have hu2 : upairName ∅ τ₁ τ₂ ∈ TransitiveModel.powersetIn M (ZFSet.prod B {∅}) :=
    (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hBM hs0M)).mpr
      ⟨TransitiveModel.upair_mem (TransitiveModel.pair_mem h1M h0M)
        (TransitiveModel.pair_mem h2M h0M),
        fun z hz => by
          rcases ZFSet.mem_pair.mp hz with rfl | rfl
          · exact ZFSet.pair_mem_prod.mpr ⟨h1, ZFSet.mem_singleton.mpr rfl⟩
          · exact ZFSet.pair_mem_prod.mpr ⟨h2, ZFSet.mem_singleton.mpr rfl⟩⟩
  refine (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hBM hs0M)) hs0M)).mpr
    ⟨opairName_mem h0M h1M h2M, fun z hz => ?_⟩
  rcases ZFSet.mem_pair.mp hz with rfl | rfl
  · exact ZFSet.pair_mem_prod.mpr ⟨hu1, ZFSet.mem_singleton.mpr rfl⟩
  · exact ZFSet.pair_mem_prod.mpr ⟨hu2, ZFSet.mem_singleton.mpr rfl⟩

/-- The name for the order of the Laver trees of the extension by `(P, le)`, where `P` has top
element `∅`. -/
noncomputable def laverStageQle (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun z => ∃ τ₁ ∈ laverNiceB M P le, ∃ τ₂ ∈ laverNiceB M P le, ∃ p ∈ P,
    z = ZFSet.pair (opairName (∅ : ZFSet.{u}) τ₁ τ₂) p ∧
    LaverForcesTree M P le p τ₁ ∧ LaverForcesTree M P le p τ₂ ∧
    LaverForcesSub M P le p τ₁ τ₂)
    (ZFSet.prod (opairNameAmbient M (laverNiceB M P le)) P)

theorem laverStageQP_mem {M : Set ZFSet.{u}} [TransitiveModel M] {P le : ZFSet.{u}}
    (hPM : P ∈ M) (hleM : le ∈ M) : laverStageQP M P le ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hBM := laverNiceB_mem hPM hleM
  have hFT := ((definable_laverForcesTree M).spec hPM).spec hleM
  have hD1 : Definable1 M (fun z => ∃ τ ∈ laverNiceB M P le, ∃ p ∈ P,
      z = ZFSet.pair τ p ∧ LaverForcesTree M P le p τ) :=
    (DefinablePred.bex_const hTrans hBM (DefinablePred.bex_const hTrans hPM
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hFT.reindex (fun | 0 => 0 | _ => 1))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hBM hPM)

theorem laverStageQle_mem {M : Set ZFSet.{u}} [TransitiveModel M] {P le : ZFSet.{u}}
    (hPM : P ∈ M) (hleM : le ∈ M) : laverStageQle M P le ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hBM := laverNiceB_mem hPM hleM
  have hAmbM := opairNameAmbient_mem hBM
  have hFT := ((definable_laverForcesTree M).spec hPM).spec hleM
  have hFS := ((definable_laverForcesSub M).spec hPM).spec hleM
  have hOp := ((pureDelta0_isOpairName 3 1 2 0).toDefinablePred.reindex
    (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec h0M
  have hD1 : Definable1 M (fun z => ∃ τ₁ ∈ laverNiceB M P le, ∃ τ₂ ∈ laverNiceB M P le, ∃ p ∈ P,
      (∃ o ∈ opairNameAmbient M (laverNiceB M P le),
        o = opairName (∅ : ZFSet.{u}) τ₁ τ₂ ∧ z = ZFSet.pair o p) ∧
      LaverForcesTree M P le p τ₁ ∧ LaverForcesTree M P le p τ₂ ∧
      LaverForcesSub M P le p τ₁ τ₂) :=
    (DefinablePred.bex_const hTrans hBM (DefinablePred.bex_const hTrans hBM
      (DefinablePred.bex_const hTrans hPM
        ((DefinablePred.bex_const hTrans hAmbM
            ((hOp.reindex (fun | 0 => 0 | 1 => 3 | _ => 2)).and
              (Delta0Pred.isPair hTrans hNe 0 1 4).toDefinable)).and
          ((hFT.reindex (fun | 0 => 0 | _ => 2)).and
            ((hFT.reindex (fun | 0 => 0 | _ => 1)).and
              (hFS.reindex (fun | 0 => 0 | 1 => 2 | _ => 1)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem hAmbM hPM)
  refine exists_congr fun τ₁ => and_congr_right fun h1 => exists_congr fun τ₂ =>
    and_congr_right fun h2 => exists_congr fun p => and_congr_right fun _ =>
    and_congr ⟨fun ⟨o, _, hEq, hz⟩ => hEq ▸ hz,
      fun hz => ⟨opairName ∅ τ₁ τ₂, opairName_mem_ambient hBM h1 h2, rfl, hz⟩⟩ Iff.rfl

theorem definable_laverStageQP (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ => ρ 2 = laverStageQP M (ρ 0) (ρ 1)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hBDef := definable_laverNiceB M
  have hFT := definable_laverForcesTree M
  -- `z ∈ laverStageQP M P le ↔ ∃ B ∈ M, B = laverNiceB M P le ∧ ∃ τ ∈ B, ∃ p ∈ P, z = (τ, p) ∧ ...`
  have hMemQP : DefinablePred M (fun ρ => ρ 0 ∈ laverStageQP M (ρ 1) (ρ 2)) :=
    (DefinablePred.ex ((hBDef.reindex (fun | 0 => 2 | 1 => 3 | _ => 0)).and
      (DefinablePred.bex hTrans 0 (DefinablePred.bex hTrans 3
        ((Delta0Pred.isPair hTrans hNe 1 0 3).toDefinable.and
          (hFT.reindex (fun | 0 => 4 | 1 => 5 | 2 => 0 | _ => 1))))))).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, laverStageQP, ZFSet.mem_sep]
      constructor
      · rintro ⟨B, _, rfl, τ, hτ, p, hp, hEq, hF⟩
        exact ⟨hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hτ, hp⟩, τ, hτ, p, hp, hEq, hF⟩
      · rintro ⟨_, τ, hτ, p, hp, hEq, hF⟩
        exact ⟨laverNiceB M (ρ 1) (ρ 2), laverNiceB_mem (hρ 1) (hρ 2), rfl, τ, hτ, p, hp, hEq, hF⟩
  refine (DefinablePred.all ((PureDelta0.mem 0 3).toPureFormula.toDefinablePred.iff
    (hMemQP.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)))).of_iff fun ρ hρ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · intro hAll; ext z; constructor
    · intro hz; exact (hAll z (hTrans (hρ 2) hz)).mp hz
    · intro hz; exact (hAll z (hTrans (laverStageQP_mem (hρ 0) (hρ 1)) hz)).mpr hz
  · rintro hEq z _; rw [hEq]

theorem definable_laverStageQle (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ => ρ 2 = laverStageQle M (ρ 0) (ρ 1)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hBDef := definable_laverNiceB M
  have hFT := definable_laverForcesTree M
  have hFS := definable_laverForcesSub M
  have hOp := ((pureDelta0_isOpairName 3 1 2 0).toDefinablePred.reindex
    (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec h0M
  have hMemQle : DefinablePred M (fun ρ => ρ 0 ∈ laverStageQle M (ρ 1) (ρ 2)) :=
    (DefinablePred.ex ((hBDef.reindex (fun | 0 => 2 | 1 => 3 | _ => 0)).and
      (DefinablePred.bex hTrans 0 (DefinablePred.bex hTrans 1 (DefinablePred.bex hTrans 4
        ((DefinablePred.ex ((hOp.reindex (fun | 0 => 0 | 1 => 3 | _ => 2)).and
            (Delta0Pred.isPair hTrans hNe 0 1 5).toDefinable)).and
          ((hFT.reindex (fun | 0 => 5 | 1 => 6 | 2 => 0 | _ => 2)).and
            ((hFT.reindex (fun | 0 => 5 | 1 => 6 | 2 => 0 | _ => 1)).and
              (hFS.reindex (fun | 0 => 5 | 1 => 6 | 2 => 0 | 3 => 2 | _ => 1)))))))))).of_iff
      fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, laverStageQle, ZFSet.mem_sep]
        constructor
        · rintro ⟨B, _, rfl, τ₁, h1, τ₂, h2, p, hp, ⟨o, _, rfl, hEq⟩, hF1, hF2, hSub⟩
          exact ⟨hEq ▸ ZFSet.pair_mem_prod.mpr ⟨opairName_mem_ambient (laverNiceB_mem (hρ 1) (hρ 2))
            h1 h2, hp⟩, τ₁, h1, τ₂, h2, p, hp, hEq, hF1, hF2, hSub⟩
        · rintro ⟨_, τ₁, h1, τ₂, h2, p, hp, hEq, hF1, hF2, hSub⟩
          have hBM := laverNiceB_mem (hρ 1) (hρ 2)
          exact ⟨laverNiceB M (ρ 1) (ρ 2), hBM, rfl, τ₁, h1, τ₂, h2, p, hp,
            ⟨opairName ∅ τ₁ τ₂, opairName_mem h0M (hTrans hBM h1) (hTrans hBM h2), rfl, hEq⟩,
            hF1, hF2, hSub⟩
  refine (DefinablePred.all ((PureDelta0.mem 0 3).toPureFormula.toDefinablePred.iff
    (hMemQle.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)))).of_iff fun ρ hρ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · intro hAll; ext z; constructor
    · intro hz; exact (hAll z (hTrans (hρ 2) hz)).mp hz
    · intro hz; exact (hAll z (hTrans (laverStageQle_mem (hρ 0) (hρ 1)) hz)).mpr hz
  · rintro hEq z _; rw [hEq]

/-- Valuation of any nice name `τ ∈ laverNiceB M P.P P.le` under `G`. -/
theorem mem_val_laverNiceB {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) (hOne : P.one = ∅) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {τ : ZFSet.{u}} (hτB : τ ∈ laverNiceB M P.P P.le) {x : ZFSet.{u}} :
    x ∈ val G τ ↔ x ∈ finSeqs ZFSet.omega.{u} ∧
      ∃ q ∈ G, ZFSet.pair (check (∅ : ZFSet.{u}) x) q ∈ τ := by
  have hSub := ((mem_laverNiceB P.P_mem).mp hτB).2.1
  have h0G : (∅ : ZFSet.{u}) ∈ G := hOne ▸ hG.one_mem
  rw [mem_val]
  constructor
  · rintro ⟨c, q, hcq, hqG, rfl⟩
    obtain ⟨hcImg, _⟩ := ZFSet.pair_mem_prod.mp (hSub hcq)
    obtain ⟨s, hsFS, rfl⟩ := mem_finSeqsCkImg.mp hcImg
    rw [val_check h0G s]
    exact ⟨hsFS, q, hqG, hcq⟩
  · rintro ⟨hxFS, q, hqG, hcq⟩
    exact ⟨check ∅ x, q, hcq, hqG, val_check h0G x⟩

/-- `LaverForcedIn` characterizes forcing membership for nice names. -/
private theorem laverForcedIn_iff_forall_generic {M : CTM.{u}} (P : ForcingPoset M.carrier)
    (hOne : P.one = ∅) {p τ s : ZFSet.{u}} (hp : p ∈ P.P)
    (hτB : τ ∈ laverNiceB M.carrier P.P P.le) (hs : s ∈ finSeqs ZFSet.omega.{u}) :
    LaverForcedIn P.P P.le p τ (check (∅ : ZFSet.{u}) s) ↔
      ∀ (G : Set ZFSet.{u}), IsGeneric P G → p ∈ G → s ∈ val G τ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hτM := ((mem_laverNiceB P.P_mem).mp hτB).1
  have hsM := hTrans (finSeqs_mem_of_mem TransitiveModel.omega_mem) hs
  have hCkM := check_mem (TransitiveModel.empty_mem M.carrier) hsM
  constructor
  · intro hF G hG hpG
    let D := ZFSet.sep (fun u => ∃ q ∈ P.P, P.Le u q ∧ ZFSet.pair (check ∅ s) q ∈ τ) P.P
    have hDM : D ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ q ∈ ρ 1, ZFSet.pair (ρ 0) q ∈ ρ 2 ∧ ZFSet.pair (ρ 3) q ∈ ρ 4) :=
        PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.pair_mem 4 0 5))
      exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 (M := M.carrier)
        [P.P, P.le, check ∅ s, τ] fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact P.P_mem
          · exact P.le_mem
          · exact hCkM
          · exact hτM).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]; rfl) P.P_mem
    have hDense : P.IsDenseBelow p D := fun r hrP hrp => by
      obtain ⟨u, huP, hur, q, hqP, huq, hcq⟩ := hF r hrP hrp
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, q, hqP, huq, hcq⟩, hur⟩
    obtain ⟨u, huG, huD, _⟩ := hG.meets_denseBelow hpG hDM hDense
    obtain ⟨_, q, hqP, huq, hcq⟩ := ZFSet.mem_sep.mp huD
    exact (mem_val_laverNiceB P hOne hG hτB).mpr ⟨hs, q, hG.upward huG hqP huq, hcq⟩
  · intro hAll r hrP hrp
    obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
    have hpG : p ∈ G := hG.upward hrG hp hrp
    obtain ⟨_, q, hqG, hcq⟩ := (mem_val_laverNiceB P hOne hG hτB).mp (hAll G hG hpG)
    obtain ⟨u, huG, hur, huq⟩ := hG.directed hrG hqG
    exact ⟨u, hG.subset huG, hur, q, hG.subset hqG, huq, hcq⟩

/-- `LaverForcesStem` characterizes forcing `IsLaverStem (val G τ) s` for nice `τ`. -/
theorem laverForcesStem_iff_forall_generic {M : CTM.{u}} (P : ForcingPoset M.carrier)
    (hOne : P.one = ∅) {w τ s : ZFSet.{u}} (hw : w ∈ P.P)
    (hτB : τ ∈ laverNiceB M.carrier P.P P.le) (hs : s ∈ finSeqs ZFSet.omega.{u}) :
    LaverForcesStem M.carrier P.P P.le w τ s ↔
      ∀ (G : Set ZFSet.{u}), IsGeneric P G → w ∈ G → IsLaverStem (val G τ) s := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hτM := ((mem_laverNiceB P.P_mem).mp hτB).1
  constructor
  · rintro ⟨⟨cs, hcsImg, hscs, hFs⟩, hComp, hBranch⟩ G hG hwG
    have hcsEq : cs = check ∅ s := (pair_mem_finSeqsCkMap.mp hscs).2
    refine ⟨(laverForcedIn_iff_forall_generic P hOne hw hτB hs).mp (hcsEq ▸ hFs) G hG hwG,
      fun t ht => ?_, fun t ht hst N hNW => ?_⟩
    · obtain ⟨htFS, q, hqG, hcq⟩ := (mem_val_laverNiceB P hOne hG hτB).mp ht
      obtain ⟨u, huG, huw, huq⟩ := hG.directed hwG hqG
      exact hComp t htFS _ (mem_finSeqsCkImg.mpr ⟨t, htFS, rfl⟩)
        (pair_mem_finSeqsCkMap.mpr ⟨htFS, rfl⟩) u (hG.subset huG) huw ⟨q, hG.subset hqG, huq, hcq⟩
    · obtain ⟨htFS, q, hqG, hcq⟩ := (mem_val_laverNiceB P hOne hG hτB).mp ht
      obtain ⟨r₀, hr₀G, hr₀w, hr₀q⟩ := hG.directed hwG hqG
      have htM := hTrans hFS htFS; have hNM := hTrans hW hNW
      let D := ZFSet.sep (fun u => ∃ k ∈ ZFSet.omega.{u}, N ∈ k ∧
        ∃ tk ∈ ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u}, tk = ZFSet.pair t k ∧
        ∃ c' ∈ finSeqsCkImg M.carrier, ZFSet.pair tk c' ∈ finSeqsSnocCkMap M.carrier ∧
          ∃ q' ∈ P.P, P.Le u q' ∧ ZFSet.pair c' q' ∈ τ) P.P
      have hDM : D ∈ M.carrier := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            -- `0=u, 1=ω, 2=N, 3=FS×ω, 4=t, 5=CkImg, 6=SnocCkMap, 7=P, 8=le, 9=τ`
            ∃ k ∈ ρ 1, ρ 2 ∈ k ∧ ∃ tk ∈ ρ 3, tk = ZFSet.pair (ρ 4) k ∧
              ∃ c' ∈ ρ 5, ZFSet.pair tk c' ∈ ρ 6 ∧
                ∃ q' ∈ ρ 7, ZFSet.pair (ρ 0) q' ∈ ρ 8 ∧ ZFSet.pair c' q' ∈ ρ 9) :=
          PureDelta0.bex 1 ((PureDelta0.mem 3 0).and (PureDelta0.bex 4
            ((PureDelta0.isPair 6 1 0).and (PureDelta0.bex 7 ((PureDelta0.pair_mem 1 0 9).and
              (PureDelta0.bex 10 ((PureDelta0.pair_mem 4 0 12).and
                (PureDelta0.pair_mem 1 0 13))))))))
        exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 (M := M.carrier)
          [ZFSet.omega.{u}, N, ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u}, t,
            finSeqsCkImg M.carrier, finSeqsSnocCkMap M.carrier, P.P, P.le, τ] fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
            · exact hW
            · exact hNM
            · exact TransitiveModel.prod_mem hFS hW
            · exact htM
            · exact finSeqsCkImg_mem M.carrier
            · exact finSeqsSnocCkMap_mem M.carrier
            · exact P.P_mem
            · exact P.le_mem
            · exact hτM).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]; rfl) P.P_mem
      have hDense : P.IsDenseBelow r₀ D := fun r hrP hrr₀ => by
        obtain ⟨u, huP, hur, k, hkW, hNk, c', hc'Img, hSn, q', hq'P, huq', hc'q'⟩ :=
          hBranch t htFS hst _ (mem_finSeqsCkImg.mpr ⟨t, htFS, rfl⟩)
            (pair_mem_finSeqsCkMap.mpr ⟨htFS, rfl⟩) r hrP (hrr₀.trans hr₀w)
            ⟨q, hG.subset hqG, hrr₀.trans hr₀q, hcq⟩ N hNW
        exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, k, hkW, hNk, ZFSet.pair t k,
          ZFSet.pair_mem_prod.mpr ⟨htFS, hkW⟩, rfl, c', hc'Img, hSn, q', hq'P, huq', hc'q'⟩, hur⟩
      obtain ⟨u, huG, huD, _⟩ := hG.meets_denseBelow hr₀G hDM hDense
      obtain ⟨_, k, hkW, hNk, tk, _, rfl, c', _, hSn, q', hq'P, huq', hc'q'⟩ := ZFSet.mem_sep.mp huD
      have hc'Eq : c' = check ∅ (snoc t k) := (pair_mem_finSeqsSnocCkMap.mp hSn).2.2
      exact ⟨k, hkW, hNk, (mem_val_laverNiceB P hOne hG hτB).mpr
        ⟨snoc_mem_finSeqs htFS hkW, q', hG.upward huG hq'P huq', hc'Eq ▸ hc'q'⟩⟩
  · intro hAll
    refine ⟨⟨check ∅ s, mem_finSeqsCkImg.mpr ⟨s, hs, rfl⟩,
        pair_mem_finSeqsCkMap.mpr ⟨hs, rfl⟩,
        (laverForcedIn_iff_forall_generic P hOne hw hτB hs).mpr fun G hG hwG => (hAll G hG hwG).1⟩,
      fun t htFS c _ htc u huP huw ⟨q, hqP, huq, hcq⟩ => ?_,
      fun t htFS hst c _ htc r hrP hrw ⟨q, hqP, hrq, hcq⟩ N hNW => ?_⟩
    · have hcEq := (pair_mem_finSeqsCkMap.mp htc).2
      obtain ⟨G, hG, huG⟩ := exists_generic M P huP
      have htVal : t ∈ val G τ := (mem_val_laverNiceB P hOne hG hτB).mpr
        ⟨htFS, q, hG.upward huG hqP huq, hcEq ▸ hcq⟩
      exact (hAll G hG (hG.upward huG hw huw)).2.1 t htVal
    · have hcEq := (pair_mem_finSeqsCkMap.mp htc).2
      obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
      have htVal : t ∈ val G τ := (mem_val_laverNiceB P hOne hG hτB).mpr
        ⟨htFS, q, hG.upward hrG hqP hrq, hcEq ▸ hcq⟩
      obtain ⟨k, hkW, hNk, hsnVal⟩ := (hAll G hG (hG.upward hrG hw hrw)).2.2 t htVal hst N hNW
      obtain ⟨_, q', hq'G, hcq'⟩ := (mem_val_laverNiceB P hOne hG hτB).mp hsnVal
      obtain ⟨u, huG, hur, huq'⟩ := hG.directed hrG hq'G
      exact ⟨u, hG.subset huG, hur, k, hkW, hNk, check ∅ (snoc t k),
        mem_finSeqsCkImg.mpr ⟨_, snoc_mem_finSeqs htFS hkW, rfl⟩,
        pair_mem_finSeqsSnocCkMap.mpr ⟨htFS, hkW, rfl⟩, q', hG.subset hq'G, huq', hcq'⟩

/-- `LaverForcesTree` characterizes forcing `IsLaverTree M[G] (val G τ)` for nice `τ`. -/
private theorem laverForcesTree_iff_forall_generic {M : CTM.{u}} (P : ForcingPoset M.carrier)
    (hOne : P.one = ∅) {p τ : ZFSet.{u}} (hp : p ∈ P.P)
    (hτB : τ ∈ laverNiceB M.carrier P.P P.le) :
    LaverForcesTree M.carrier P.P P.le p τ ↔
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), p ∈ G →
        IsLaverTree (M.extend P hG).carrier (val G τ) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hτM := ((mem_laverNiceB P.P_mem).mp hτB).1
  have hτName : IsName P.P τ := by
    rw [isName_iff]; intro z hz
    obtain ⟨c, hcImg, q, hqP, rfl⟩ := ZFSet.mem_prod.mp (((mem_laverNiceB P.P_mem).mp hτB).2.1 hz)
    obtain ⟨s, _, rfl⟩ := mem_finSeqsCkImg.mp hcImg
    exact ⟨_, q, rfl, hqP, isName_check (hOne ▸ P.one_mem_P) s⟩
  constructor
  · rintro ⟨hPref, hStemD⟩ G hG hpG
    refine ⟨⟨τ, hτM, hτName, rfl⟩, fun x hx => ((mem_val_laverNiceB P hOne hG hτB).mp hx).1,
      fun t ht m hm => ?_, ?_⟩
    · obtain ⟨htFS, q, hqG, hcq⟩ := (mem_val_laverNiceB P hOne hG hτB).mp ht
      obtain ⟨r₀, hr₀G, hr₀p, hr₀q⟩ := hG.directed hpG hqG
      have hO := isOrdinal_omega.mem (finSeqs_dom_mem_omega htFS)
      have hmW := isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega htFS) hm
      have hrFS := restrict_mem_finSeqs htFS (fun _ hx => hO.isTransitive _ hm hx) hmW
      have hF : LaverForcedIn P.P P.le r₀ τ (check ∅ (restrict t m)) := fun r hrP hrr₀ =>
        hPref t htFS _ (mem_finSeqsCkImg.mpr ⟨t, htFS, rfl⟩)
          (pair_mem_finSeqsCkMap.mpr ⟨htFS, rfl⟩) m hm _ (mem_finSeqsCkImg.mpr ⟨_, hrFS, rfl⟩)
          (pair_mem_finSeqsRestrCkMap.mpr ⟨htFS, hm, rfl⟩) r hrP (P.le_trans hrr₀ hr₀p)
          ⟨q, hG.subset hqG, P.le_trans hrr₀ hr₀q, hcq⟩
      exact (laverForcedIn_iff_forall_generic P hOne (hG.subset hr₀G) hτB hrFS).mp hF G hG hr₀G
    · let D := ZFSet.sep (fun w => ∃ s ∈ finSeqs ZFSet.omega.{u},
          LaverForcesStem M.carrier P.P P.le w τ s) P.P
      have hDM : D ∈ M.carrier := TransitiveModel.sep_mem_of_definable
        ((DefinablePred.bex_const hTrans hFS
          (((((definable_laverForcesStem M.carrier).spec P.P_mem).spec P.le_mem).reindex
            (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hτM |>.reindex
            (fun | 0 => 1 | _ => 0))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]) P.P_mem
      have hDense : P.IsDenseBelow p D := fun r hrP hrp => by
        obtain ⟨w, hwP, hwr, s, hsFS, hSt⟩ := hStemD r hrP hrp
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, s, hsFS, hSt⟩, hwr⟩
      obtain ⟨w, hwG, hwD, _⟩ := hG.meets_denseBelow hpG hDM hDense
      obtain ⟨hwP, s, hsFS, hSt⟩ := ZFSet.mem_sep.mp hwD
      exact ⟨s, (laverForcesStem_iff_forall_generic P hOne hwP hτB hsFS).mp hSt G hG hwG⟩
  · intro hAll
    refine ⟨fun t htFS c _ htc m hm c' _ htm r hrP hrp ⟨q, hqP, hrq, hcq⟩ => ?_,
      fun r hrP hrp => ?_⟩
    · have hcEq := (pair_mem_finSeqsCkMap.mp htc).2
      have hc'Eq := (pair_mem_finSeqsRestrCkMap.mp htm).2.2
      obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
      have htVal : t ∈ val G τ := (mem_val_laverNiceB P hOne hG hτB).mpr
        ⟨htFS, q, hG.upward hrG hqP hrq, hcEq ▸ hcq⟩
      have hResVal : restrict t m ∈ val G τ := (hAll G hG (hG.upward hrG hp hrp)).2.2.1 t htVal m hm
      obtain ⟨_, q', hq'G, hc'q'⟩ := (mem_val_laverNiceB P hOne hG hτB).mp hResVal
      obtain ⟨u, huG, hur, huq'⟩ := hG.directed hrG hq'G
      exact ⟨u, hG.subset huG, hur, q', hG.subset hq'G, huq', hc'Eq.symm ▸ hc'q'⟩
    · obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
      have hTree := hAll G hG (hG.upward hrG hp hrp)
      obtain ⟨s, hSt⟩ := hTree.2.2.2
      have hsFS : s ∈ finSeqs ZFSet.omega.{u} := hTree.2.1 hSt.1
      have hsM := hTrans hFS hsFS
      -- Use `truth_lemma` on `pureDelta0_isLaverStem` to find `w ∈ G` forcing `IsLaverStem τ s`!
      obtain ⟨φSt, _, hφSt⟩ := pureDelta0_isLaverStem.{u} 0 1 2
      let σs : ℕ → ZFSet.{u} := fun | 0 => check ∅ ZFSet.omega.{u} | 1 => τ | _ => check ∅ s
      have hσM : ∀ i, σs i ∈ M.carrier := fun i => by
        rcases i with _ | _ | _
        · exact check_mem (TransitiveModel.empty_mem M.carrier) hW
        · exact hτM
        · exact check_mem (TransitiveModel.empty_mem M.carrier) hsM
      have hσName : ∀ i, IsName P.P (σs i) := fun i => by
        rcases i with _ | _ | _
        · exact isName_check (hOne ▸ P.one_mem_P) _
        · exact hτName
        · exact isName_check (hOne ▸ P.one_mem_P) _
      have hMGTrans := TransitiveModel.trans (M := (M.extend P hG).carrier)
      have hReal : Realize (M.extend P hG).carrier φSt (val G ∘ σs) := by
        rw [show val G ∘ σs = fun i => val G (σs i) from rfl,
          hφSt (M.extend P hG).carrier hMGTrans _ fun i => ⟨σs i, hσM i, hσName i, rfl⟩]
        simp only [σs, val_check (hOne ▸ hG.one_mem)]
        exact (isLaverStem_iff_pureDelta0 hTree.2.1).mpr hSt
      obtain ⟨q₀, hq₀G, hq₀F⟩ := (truth_lemma hG φSt hσM hσName).mp hReal
      obtain ⟨w, hwG, hwr, hwq₀⟩ := hG.directed hrG hq₀G
      refine ⟨w, hG.subset hwG, hwr, s, hsFS,
        (laverForcesStem_iff_forall_generic P hOne (hG.subset hwG) hτB hsFS).mpr
          fun H hH hwH => ?_⟩
      have hHTrans := TransitiveModel.trans (M := (M.extend P hH).carrier)
      have hRealH : Realize (M.extend P hH).carrier φSt (val H ∘ σs) :=
        (truth_lemma hH φSt hσM hσName).mpr ⟨q₀, hH.upward hwH (hG.subset hq₀G) hwq₀, hq₀F⟩
      rw [show val H ∘ σs = fun i => val H (σs i) from rfl,
        hφSt (M.extend P hH).carrier hHTrans _ fun i => ⟨σs i, hσM i, hσName i, rfl⟩] at hRealH
      simp only [σs, val_check (hOne ▸ hH.one_mem)] at hRealH
      exact (isLaverStem_iff_pureDelta0 fun _ hx => ((mem_val_laverNiceB P hOne hH hτB).mp
        hx).1).mp hRealH

/-- `LaverForcesSub` characterizes forcing `val G τ₁ ⊆ val G τ₂` for nice `τ₁, τ₂`. -/
private theorem laverForcesSub_iff_forall_generic {M : CTM.{u}} (P : ForcingPoset M.carrier)
    (hOne : P.one = ∅) {p τ₁ τ₂ : ZFSet.{u}} (hp : p ∈ P.P)
    (h1 : τ₁ ∈ laverNiceB M.carrier P.P P.le) (h2 : τ₂ ∈ laverNiceB M.carrier P.P P.le) :
    LaverForcesSub M.carrier P.P P.le p τ₁ τ₂ ↔
      ∀ (G : Set ZFSet.{u}), IsGeneric P G → p ∈ G → val G τ₁ ⊆ val G τ₂ := by
  constructor
  · intro hSub G hG hpG t ht
    obtain ⟨htFS, q, hqG, hcq⟩ := (mem_val_laverNiceB P hOne hG h1).mp ht
    obtain ⟨r₀, hr₀G, hr₀p, hr₀q⟩ := hG.directed hpG hqG
    have hF : LaverForcedIn P.P P.le r₀ τ₂ (check ∅ t) := fun r hrP hrr₀ =>
      hSub (check ∅ t) (mem_finSeqsCkImg.mpr ⟨t, htFS, rfl⟩) r hrP (P.le_trans hrr₀ hr₀p)
        ⟨q, hG.subset hqG, P.le_trans hrr₀ hr₀q, hcq⟩
    exact (laverForcedIn_iff_forall_generic P hOne (hG.subset hr₀G) h2 htFS).mp hF G hG hr₀G
  · intro hAll c hcImg r hrP hrp ⟨q, hqP, hrq, hcq⟩
    obtain ⟨t, htFS, rfl⟩ := mem_finSeqsCkImg.mp hcImg
    obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
    have ht1 : t ∈ val G τ₁ :=
      (mem_val_laverNiceB P hOne hG h1).mpr ⟨htFS, q, hG.upward hrG hqP hrq, hcq⟩
    obtain ⟨_, q', hq'G, hcq'⟩ :=
      (mem_val_laverNiceB P hOne hG h2).mp (hAll G hG (hG.upward hrG hp hrp) ht1)
    obtain ⟨u, huG, hur, huq'⟩ := hG.directed hrG hq'G
    exact ⟨u, hG.subset huG, hur, q', hG.subset hq'G, huq', hcq'⟩

/-- For every `P`-name `σ` in `M` there is a nice name `τ ∈ laverNiceB M P.P P.le` such that
`val G τ = val G σ ∩ finSeqs ω` for every filter `G` which is generic for `P` over `M`. -/
theorem exists_laverNiceB_equiv (M : CTM.{u}) (P : ForcingPoset M.carrier) (hOne : P.one = ∅)
    {σ : ZFSet.{u}} (hσM : σ ∈ M.carrier) (hσName : IsName P.P σ) :
    ∃ τ ∈ laverNiceB M.carrier P.P P.le, ∀ (G : Set ZFSet.{u}), IsGeneric P G →
      val G τ = val G σ ∩ finSeqs ZFSet.omega.{u} := by
  have : TransitiveModel M.carrier := M.model
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  obtain ⟨F, hFFuns, _, hFVal⟩ := ccc_nice_antichain_map M P hFS hσM hσName
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hFS (antichainsIn_mem P)).mp hFFuns
  let τ := ZFSet.sep (fun z => ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ c ∈ finSeqsCkImg M.carrier,
    ∃ A ∈ antichainsIn M.carrier P, ∃ q ∈ P.P,
      ZFSet.pair s c ∈ finSeqsCkMap M.carrier ∧ ZFSet.pair s A ∈ F ∧ q ∈ A ∧ z = ZFSet.pair c q)
    (ZFSet.prod (finSeqsCkImg M.carrier) P.P)
  have hτM : τ ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=z, 1=FS, 2=CkImg, 3=Ant, 4=P, 5=CkMap, 6=F`
        ∃ s ∈ ρ 1, ∃ c ∈ ρ 2, ∃ A ∈ ρ 3, ∃ q ∈ ρ 4,
          ZFSet.pair s c ∈ ρ 5 ∧ ZFSet.pair s A ∈ ρ 6 ∧ q ∈ A ∧ ρ 0 = ZFSet.pair c q) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 7
        ((PureDelta0.pair_mem 3 2 9).and ((PureDelta0.pair_mem 3 1 10).and
          ((PureDelta0.mem 0 1).and (PureDelta0.isPair 2 0 4)))))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 (M := M.carrier)
      [finSeqs ZFSet.omega.{u}, finSeqsCkImg M.carrier, antichainsIn M.carrier P, P.P,
        finSeqsCkMap M.carrier, F] fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact hFS
          · exact finSeqsCkImg_mem M.carrier
          · exact antichainsIn_mem P
          · exact P.P_mem
          · exact finSeqsCkMap_mem M.carrier
          · exact hFM).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (finSeqsCkImg_mem M.carrier) P.P_mem)
  have hτPair : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ q ∈ P.P,
      ZFSet.pair (check ∅ s) q ∈ τ ↔ q ∈ apply F s := fun s hs q hq => by
    simp only [τ, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, s', hs', c', _, A', _, q', _, hs'c, hs'A, hq'A, hEq⟩
      obtain ⟨hcEq, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hss' : s' = s := by
        have h1 := (pair_mem_finSeqsCkMap.mp hs'c).2
        rw [← hcEq] at h1
        have hV1 := val_check (G := {(∅ : ZFSet.{u})}) (Set.mem_singleton ∅) s'
        have hV2 := val_check (G := {(∅ : ZFSet.{u})}) (Set.mem_singleton ∅) s
        rw [← hV1, ← h1, hV2]
      subst hss'
      have hAEq : A' = apply F s' := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hs'A).symm
      exact hAEq ▸ hq'A
    · intro hqF
      have hAF := pair_apply_mem (isFunction_of_isFunc hFFunc) (dom_eq_of_isFunc hFFunc ▸ hs)
      exact ⟨⟨mem_finSeqsCkImg.mpr ⟨s, hs, rfl⟩, hq⟩, s, hs, check ∅ s,
        mem_finSeqsCkImg.mpr ⟨s, hs, rfl⟩, apply F s, apply_mem_codomain hFFunc hs, q, hq,
        pair_mem_finSeqsCkMap.mpr ⟨hs, rfl⟩, hAF, hqF, rfl⟩
  have hτB : τ ∈ laverNiceB M.carrier P.P P.le := by
    refine (mem_laverNiceB P.P_mem).mpr
      ⟨hτM, ZFSet.sep_subset, fun c hc p₁ hp₁ p₂ hp₂ h1 h2 hne => ?_⟩
    obtain ⟨s, hsFS, rfl⟩ := mem_finSeqsCkImg.mp hc
    have hAnti := ((mem_antichainsIn P).mp (apply_mem_codomain hFFunc hsFS)).2
    exact hAnti.2 p₁ ((hτPair s hsFS p₁ hp₁).mp h1) p₂ ((hτPair s hsFS p₂ hp₂).mp h2) hne
  refine ⟨τ, hτB, fun G hG => ZFSet.ext fun x => ?_⟩
  rw [mem_val_laverNiceB P hOne hG hτB, ZFSet.mem_inter]
  constructor
  · rintro ⟨hxFS, q, hqG, hcq⟩
    exact ⟨(hFVal x hxFS G hG).mpr ⟨q, (hτPair x hxFS q (hG.subset hqG)).mp hcq, hqG⟩, hxFS⟩
  · rintro ⟨hxVal, hxFS⟩
    obtain ⟨q, hqF, hqG⟩ := (hFVal x hxFS G hG).mp hxVal
    exact ⟨hxFS, q, hqG, (hτPair x hxFS q (hG.subset hqG)).mpr hqF⟩

/-- `check ∅ (finSeqs ω) ∈ laverNiceB M P.P P.le` when `P.one = ∅`. -/
theorem check_finSeqs_mem_laverNiceB {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) (hOne : P.one = ∅) :
    check (∅ : ZFSet.{u}) (finSeqs ZFSet.omega.{u}) ∈ laverNiceB M P.P P.le := by
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := hOne ▸ P.one_mem_P
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
  refine (mem_laverNiceB P.P_mem).mpr ⟨check_mem h0M hFS, fun z hz => ?_,
    fun c _ p₁ _ p₂ _ h1 h2 hne => ?_⟩
  · obtain ⟨s, hs, rfl⟩ := mem_check.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨mem_finSeqsCkImg.mpr ⟨s, hs, rfl⟩, h0P⟩
  · obtain ⟨_, _, hE1⟩ := mem_check.mp h1
    obtain ⟨_, _, hE2⟩ := mem_check.mp h2
    exact (hne ((ZFSet.pair_inj.mp hE1).2.trans (ZFSet.pair_inj.mp hE2).2.symm)).elim

/-- Every element of `laverNiceB M P.P P.le` is a `P`-name (when `P.one = ∅`). -/
theorem isName_of_mem_laverNiceB {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) (hOne : P.one = ∅) {τ : ZFSet.{u}}
    (hτ : τ ∈ laverNiceB M P.P P.le) : IsName P.P τ := by
  rw [isName_iff]; intro z hz
  obtain ⟨c, hcImg, q, hqP, rfl⟩ := ZFSet.mem_prod.mp (((mem_laverNiceB P.P_mem).mp hτ).2.1 hz)
  obtain ⟨s, _, rfl⟩ := mem_finSeqsCkImg.mp hcImg
  exact ⟨_, q, rfl, hqP, isName_check (hOne ▸ P.one_mem_P) s⟩

/-- Every Laver tree `T ∈ laverP M[G]` has a nice name `τ ∈ laverNiceB M P.P P.le` and a condition
`p ∈ G` forcing `LaverForcesTree M P.P P.le p τ` with `val G τ = T`. -/
theorem exists_niceName_laverForcesTree (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hOne : P.one = ∅) {G : Set ZFSet.{u}} (hG : IsGeneric P G) {T : ZFSet.{u}}
    (hT : IsLaverTree (M.extend P hG).carrier T) :
    ∃ τ ∈ laverNiceB M.carrier P.P P.le, ∃ p ∈ G,
      LaverForcesTree M.carrier P.P P.le p τ ∧ val G τ = T := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  obtain ⟨σ, hσM, hσName, rfl⟩ := hT.1
  obtain ⟨τ, hτB, hτEq⟩ := exists_laverNiceB_equiv M P hOne hσM hσName
  have hτVal : val G τ = val G σ := (hτEq G hG).trans (ZFSet.ext fun x => by
    rw [ZFSet.mem_inter]; exact ⟨fun h => h.1, fun hx => ⟨hx, hT.2.1 hx⟩⟩)
  have hτM := ((mem_laverNiceB P.P_mem).mp hτB).1
  have hτName := isName_of_mem_laverNiceB P hOne hτB
  obtain ⟨φTr, _, hφTr⟩ := (PureDelta0.subset 0 1).and
    ((PureDelta0.ball 0 (PureDelta0.ball_dom 0
        (PureDelta0.bex 2 (pureDelta0_isRestrict 0 2 1)))).and
      (PureDelta0.bex 0 (pureDelta0_isLaverStem 3 1 0)))
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => τ | 1 => check ∅ (finSeqs ZFSet.omega.{u}) | _ => check ∅ ZFSet.omega.{u}
  have hρM : ∀ i, ρ i ∈ M.carrier := fun i => by
    rcases i with _ | _ | _
    · exact hτM
    · exact check_mem (TransitiveModel.empty_mem M.carrier)
        (finSeqs_mem_of_mem TransitiveModel.omega_mem)
    · exact check_mem (TransitiveModel.empty_mem M.carrier) TransitiveModel.omega_mem
  have hρName : ∀ i, IsName P.P (ρ i) := fun i => by
    rcases i with _ | _ | _
    · exact hτName
    · exact isName_check (hOne ▸ P.one_mem_P) _
    · exact isName_check (hOne ▸ P.one_mem_P) _
  have hRealG : Realize MG φTr (val G ∘ ρ) := by
    rw [show val G ∘ ρ = fun i => val G (ρ i) from rfl,
      hφTr MG (TransitiveModel.trans (M := MG)) _ fun i => ⟨ρ i, hρM i, hρName i, rfl⟩]
    simp only [ρ, envCons_zero, envCons_succ, val_check (hOne ▸ hG.one_mem), hτVal]
    obtain ⟨s, hSt⟩ := hT.2.2.2
    exact ⟨hT.2.1, fun t ht m hm => ⟨restrict t m, hT.2.2.1 t ht m hm, rfl⟩,
      s, hSt.1, (isLaverStem_iff_pureDelta0 hT.2.1).mpr hSt⟩
  obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG φTr hρM hρName).mp hRealG
  refine ⟨τ, hτB, p, hpG,
    (laverForcesTree_iff_forall_generic P hOne (hG.subset hpG) hτB).mpr fun H hH hpH => ?_, hτVal⟩
  have hRealH : Realize (M.extend P hH).carrier φTr (fun i => val H (ρ i)) :=
    (truth_lemma hH φTr hρM hρName).mpr ⟨p, hpH, hpF⟩
  rw [hφTr (M.extend P hH).carrier (TransitiveModel.trans (M := (M.extend P hH).carrier)) _
    fun i => ⟨ρ i, hρM i, hρName i, rfl⟩] at hRealH
  simp only [ρ, envCons_zero, envCons_succ, val_check (hOne ▸ hH.one_mem)] at hRealH
  obtain ⟨hSubH, hPrefH, s, _, hStH⟩ := hRealH
  exact ⟨⟨τ, hτM, hτName, rfl⟩, hSubH, fun t ht m hm =>
    let ⟨r, hr, hEq⟩ := hPrefH t ht m hm; hEq ▸ hr, s, (isLaverStem_iff_pureDelta0 hSubH).mp hStH⟩

theorem val_laverStageQP (M : CTM.{u}) (P : ForcingPoset M.carrier) (hOne : P.one = ∅)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    haveI : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
    val G (laverStageQP M.carrier P.P P.le) = laverP (M.extend P hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  ext T; rw [mem_val, mem_laverP]; constructor
  · rintro ⟨τ, p, hMem, hpG, rfl⟩
    obtain ⟨_, τ', hτB, p', hpP, hEq, hFT⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (laverForcesTree_iff_forall_generic P hOne hpP hτB).mp hFT G hG hpG
  · intro hT
    obtain ⟨τ, hτB, p, hpG, hpF, hVal⟩ := exists_niceName_laverForcesTree M P hOne hG hT
    exact ⟨τ, p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hτB, hG.subset hpG⟩,
      τ, hτB, p, hG.subset hpG, rfl, hpF⟩, hpG, hVal⟩

theorem val_laverStageQle (M : CTM.{u}) (P : ForcingPoset M.carrier) (hOne : P.one = ∅)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    haveI : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
    val G (laverStageQle M.carrier P.P P.le) = laverLe (M.extend P hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  ext pr; rw [mem_val]; constructor
  · rintro ⟨o, p, hMem, hpG, rfl⟩
    obtain ⟨_, τ₁, h1B, τ₂, h2B, p', hpP, hEq, hF1, hF2, hSub⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rw [val_opairName (hOne ▸ hG.one_mem)]
    exact laverPoset_le_iff.mpr
      ⟨(laverForcesTree_iff_forall_generic P hOne hpP h1B).mp hF1 G hG hpG,
        (laverForcesTree_iff_forall_generic P hOne hpP h2B).mp hF2 G hG hpG,
        (laverForcesSub_iff_forall_generic P hOne hpP h1B h2B).mp hSub G hG hpG⟩
  · intro hpr
    obtain ⟨hProd, T₁, T₂, rfl, hSub⟩ := ZFSet.mem_sep.mp hpr
    obtain ⟨hT₁, hT₂⟩ := ZFSet.pair_mem_prod.mp hProd
    obtain ⟨τ₁, h1B, p₁, hp₁G, hp₁F, hVal₁⟩ :=
      exists_niceName_laverForcesTree M P hOne hG (mem_laverP.mp hT₁)
    obtain ⟨τ₂, h2B, p₂, hp₂G, hp₂F, hVal₂⟩ :=
      exists_niceName_laverForcesTree M P hOne hG (mem_laverP.mp hT₂)
    obtain ⟨φSub, _, hφSub⟩ := PureDelta0.subset.{u} 0 1
    let ρs : ℕ → ZFSet.{u} := fun | 0 => τ₁ | _ => τ₂
    have hρsM : ∀ i, ρs i ∈ M.carrier := fun i => by
      cases i <;> [exact ((mem_laverNiceB P.P_mem).mp h1B).1;
        exact ((mem_laverNiceB P.P_mem).mp h2B).1]
    have hρsName : ∀ i, IsName P.P (ρs i) := fun i => by
      cases i <;> [exact isName_of_mem_laverNiceB P hOne h1B;
        exact isName_of_mem_laverNiceB P hOne h2B]
    have hRealSub : Realize MG φSub (val G ∘ ρs) := by
      rw [show val G ∘ ρs = fun i => val G (ρs i) from rfl,
        hφSub MG (TransitiveModel.trans (M := MG)) _ fun i => ⟨ρs i, hρsM i, hρsName i, rfl⟩]
      simpa [ρs, hVal₁, hVal₂] using hSub
    obtain ⟨p₃, hp₃G, hp₃F⟩ := (truth_lemma hG φSub hρsM hρsName).mp hRealSub
    obtain ⟨p₁₂, hp₁₂G, h12_1, h12_2⟩ := hG.directed hp₁G hp₂G
    obtain ⟨p, hpG, hp12, hp3⟩ := hG.directed hp₁₂G hp₃G
    have hpP := hG.subset hpG
    have hpF1 : LaverForcesTree M.carrier P.P P.le p τ₁ :=
      (laverForcesTree_iff_forall_generic P hOne hpP h1B).mpr fun H hH hpH =>
        (laverForcesTree_iff_forall_generic P hOne (hG.subset hp₁G) h1B).mp hp₁F H hH
          (hH.upward hpH (hG.subset hp₁G) (hp12.trans h12_1))
    have hpF2 : LaverForcesTree M.carrier P.P P.le p τ₂ :=
      (laverForcesTree_iff_forall_generic P hOne hpP h2B).mpr fun H hH hpH =>
        (laverForcesTree_iff_forall_generic P hOne (hG.subset hp₂G) h2B).mp hp₂F H hH
          (hH.upward hpH (hG.subset hp₂G) (hp12.trans h12_2))
    have hpSub : LaverForcesSub M.carrier P.P P.le p τ₁ τ₂ :=
      (laverForcesSub_iff_forall_generic P hOne hpP h1B h2B).mpr fun H hH hpH => by
        have hR : Realize (M.extend P hH).carrier φSub (fun i => val H (ρs i)) :=
          (truth_lemma hH φSub hρsM hρsName).mpr ⟨p₃, hH.upward hpH (hG.subset hp₃G) hp3, hp₃F⟩
        rw [hφSub (M.extend P hH).carrier (TransitiveModel.trans (M := (M.extend P hH).carrier))
          _ fun i => ⟨ρs i, hρsM i, hρsName i, rfl⟩] at hR
        exact hR
    refine ⟨opairName ∅ τ₁ τ₂, p, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr
        ⟨opairName_mem_ambient (laverNiceB_mem P.P_mem P.le_mem) h1B h2B, hpP⟩,
        τ₁, h1B, τ₂, h2B, p, hpP, rfl, hpF1, hpF2, hpSub⟩, hpG, ?_⟩
    rw [val_opairName (hOne ▸ hG.one_mem), hVal₁, hVal₂]

end

end TopologyByExample.Forcing
