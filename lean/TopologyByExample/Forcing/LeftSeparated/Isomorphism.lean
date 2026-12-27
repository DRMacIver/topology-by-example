/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.HigherSouslin.Cardinals
public import TopologyByExample.Forcing.HigherSouslin.Chains
public import TopologyByExample.Forcing.HigherSouslin.Distributive
public import TopologyByExample.Forcing.HigherSouslin.GenericTree
public import TopologyByExample.Forcing.HigherSouslin.LowerBounds
public import TopologyByExample.Forcing.HigherSouslin.Model
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.PosetSize
public import TopologyByExample.Forcing.HigherSouslin.Sealing
public import TopologyByExample.Forcing.HigherSouslin.Sentence
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.HigherSouslin.SmallForcing
public import TopologyByExample.Forcing.HigherSouslin.Souslin
public import TopologyByExample.Forcing.LeftSeparated.Limits
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# Isomorphic conditions

Two conditions, each with a chosen point, are isomorphic over an ordinal `d` if their domains have
the same points below `d` and some bijection of the domains, which fixes these points, carries one
condition and its point to the other. This is a definable equivalence relation.

We also define the code of a condition with a chosen point not below `d`. Under GCH there is a set
of size at most `ℵ₁` which contains all codes for a given `d < ω₂`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A set of ordinals `T` has at most one order isomorphism onto an ordinal: two such maps have the
same range `θ` and the same values. -/
lemma ordIso_unique {T θ1 θ2 g1 g2 : ZFSet.{u}}
    (_hTOrd : ∀ x ∈ T, ZFSet.IsOrdinal x)
    (hθ1 : ZFSet.IsOrdinal θ1) (hθ2 : ZFSet.IsOrdinal θ2)
    (hg1 : IsBijection T θ1 g1) (hg2 : IsBijection T θ2 g2)
    (hOrd1 : ∀ a ∈ T, ∀ b ∈ T, a ∈ b ↔ apply g1 a ∈ apply g1 b)
    (hOrd2 : ∀ a ∈ T, ∀ b ∈ T, a ∈ b ↔ apply g2 a ∈ apply g2 b) :
    θ1 = θ2 ∧ ∀ x ∈ T, apply g1 x = apply g2 x := by
  have hEqOn : ∀ a ∈ θ1, ∀ x ∈ T, apply g1 x = a → apply g2 x = a := by
    intro a
    induction a using ZFSet.inductionOn with
    | h a ih =>
      intro ha1 x hxT hx1
      have hSub1 : apply g2 x ⊆ a := by
        intro b hb
        have hb2 : b ∈ θ2 := hθ2.isTransitive.mem_trans hb (apply_mem_codomain hg2.1.1 hxT)
        obtain ⟨y, hyT, hyb⟩ := hg2.2.2 b hb2
        have hy2 : apply g2 y = b := apply_eq_of_mem (isFunction_of_isFunc hg2.1.1) hyb
        have hyx : y ∈ x := (hOrd2 y hyT x hxT).mpr (hy2.symm ▸ hb)
        have h1lt : apply g1 y ∈ a := hx1 ▸ (hOrd1 y hyT x hxT).mp hyx
        have h1In : apply g1 y ∈ θ1 := hθ1.isTransitive.mem_trans h1lt ha1
        have hEqY : apply g2 y = apply g1 y := ih (apply g1 y) h1lt h1In y hyT rfl
        exact (hy2.symm.trans hEqY) ▸ h1lt
      have hSub2 : a ⊆ apply g2 x := by
        intro b hb
        have hb1 : b ∈ θ1 := hθ1.isTransitive.mem_trans hb ha1
        obtain ⟨y, hyT, hyb⟩ := hg1.2.2 b hb1
        have hy1 : apply g1 y = b := apply_eq_of_mem (isFunction_of_isFunc hg1.1.1) hyb
        have hyx : y ∈ x := (hOrd1 y hyT x hxT).mpr (hx1.symm ▸ hy1.symm ▸ hb)
        have hEqY : apply g2 y = b := ih b hb hb1 y hyT hy1
        exact hEqY ▸ (hOrd2 y hyT x hxT).mp hyx
      ext b; exact ⟨fun h => hSub1 h, fun h => hSub2 h⟩
  have hEqF : ∀ x ∈ T, apply g1 x = apply g2 x := fun x hxT =>
    (hEqOn (apply g1 x) (apply_mem_codomain hg1.1.1 hxT) x hxT rfl).symm
  refine ⟨?_, hEqF⟩
  ext a; constructor
  · intro ha
    obtain ⟨x, hxT, hxa⟩ := hg1.2.2 a ha
    have h1 := apply_eq_of_mem (isFunction_of_isFunc hg1.1.1) hxa
    rw [← h1, hEqF x hxT]
    exact apply_mem_codomain hg2.1.1 hxT
  · intro ha
    obtain ⟨x, hxT, hxa⟩ := hg2.2.2 a ha
    have h2 := apply_eq_of_mem (isFunction_of_isFunc hg2.1.1) hxa
    rw [← h2, ← hEqF x hxT]
    exact apply_mem_codomain hg1.1.1 hxT

/-- Ambient space of canonical codes over `d ∈ ω₂^M`, having cardinality `≤ ℵ₁` under `GCHIn M`. -/
def leftSepBaseCodeSpace (M : Set ZFSet.{u}) [TransitiveModel M] (d : ZFSet.{u}) : ZFSet.{u} :=
  let S := ZFSet.prod (d ∪ aleph1In M) (zfNat.{u} 2)
  let CS := cntSubsetsIn M S
  let A := ZFSet.prod (ZFSet.prod S ZFSet.omega) CS
  let CA := cntSubsetsIn M A
  ZFSet.prod (cntSubsetsIn M d)
    (ZFSet.prod (aleph1In M)
      (ZFSet.prod CA (ZFSet.prod CA (ZFSet.prod CS (ZFSet.prod (aleph1In M) ZFSet.omega)))))

lemma leftSepBaseCodeSpace_mem_and_size (hGCH : GCHIn M) {d : ZFSet.{u}}
    (hd2 : d ∈ aleph2In M) :
    leftSepBaseCodeSpace M d ∈ M ∧ HasInjectionIn M (leftSepBaseCodeSpace M d) (aleph1In M) := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hdM : d ∈ M := hT h2M hd2
  have h2NatM : zfNat.{u} 2 ∈ M := hT hW (zfNat_mem_omega 2)
  have hReg1 := isRegularCardinalIn_cardSuccIn hW (isCardinalIn_alephNatIn 0) (fun _ h => h)
  have hW1Lt : ZFSet.omega.{u} ∈ aleph1In M := hReg1.2
  have h1Prod : HasInjectionIn M (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M) :=
    hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  have hd1 : HasInjectionIn M d (aleph1In M) := hasInjectionIn_of_mem_cardSuccIn h1M hd2
  have hW1 : HasInjectionIn M ZFSet.omega (aleph1In M) :=
    hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)
  have h2Inj1 : HasInjectionIn M (zfNat.{u} 2) (aleph1In M) :=
    hasInjectionIn_trans h2NatM hW h1M
      (hasInjectionIn_of_subset h2NatM (fun x hx => isOrdinal_omega.isTransitive.mem_trans hx
        (zfNat_mem_omega 2))) hW1
  have hComb : ∀ {X Y : ZFSet.{u}}, X ∈ M → Y ∈ M →
      HasInjectionIn M X (aleph1In M) → HasInjectionIn M Y (aleph1In M) →
      HasInjectionIn M (ZFSet.prod X Y) (aleph1In M) := fun {X Y} hXM hYM hX hY =>
    hasInjectionIn_trans (TransitiveModel.prod_mem hXM hYM)
      (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hXM hYM h1M h1M hX hY) h1Prod
  have hCnt1 : ∀ {X : ZFSet.{u}}, X ∈ M → HasInjectionIn M X (aleph1In M) →
      HasInjectionIn M (cntSubsetsIn M X) (aleph1In M) := fun {X} hXM hX =>
    hasInjectionIn_cntSubsetsIn_of_gch_regular hGCH h1M hReg1.1 hW1Lt hXM hX
  let S := ZFSet.prod (d ∪ aleph1In M) (zfNat.{u} 2)
  have hUM : d ∪ aleph1In M ∈ M := TransitiveModel.union_mem hdM h1M
  have hU1 : HasInjectionIn M (d ∪ aleph1In M) (aleph1In M) :=
    hasInjectionIn_union_of_card h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
      hdM h1M hd1 (hasInjectionIn_refl h1M)
  have hSM : S ∈ M := TransitiveModel.prod_mem hUM h2NatM
  have hS1 : HasInjectionIn M S (aleph1In M) := hComb hUM h2NatM hU1 h2Inj1
  let CS := cntSubsetsIn M S
  have hCSM : CS ∈ M := cntSubsetsIn_mem hSM
  have hCS1 : HasInjectionIn M CS (aleph1In M) := hCnt1 hSM hS1
  let A := ZFSet.prod (ZFSet.prod S ZFSet.omega) CS
  have hAM : A ∈ M := TransitiveModel.prod_mem (TransitiveModel.prod_mem hSM hW) hCSM
  have hA1 : HasInjectionIn M A (aleph1In M) :=
    hComb (TransitiveModel.prod_mem hSM hW) hCSM (hComb hSM hW hS1 hW1) hCS1
  let CA := cntSubsetsIn M A
  have hCAM : CA ∈ M := cntSubsetsIn_mem hAM
  have hCA1 : HasInjectionIn M CA (aleph1In M) := hCnt1 hAM hA1
  have hCdM : cntSubsetsIn M d ∈ M := cntSubsetsIn_mem hdM
  have hCd1 : HasInjectionIn M (cntSubsetsIn M d) (aleph1In M) := hCnt1 hdM hd1
  unfold leftSepBaseCodeSpace
  dsimp only
  have hP1M := TransitiveModel.prod_mem h1M hW
  have hP2M := TransitiveModel.prod_mem hCSM hP1M
  have hP3M := TransitiveModel.prod_mem hCAM hP2M
  have hP4M := TransitiveModel.prod_mem hCAM hP3M
  have hP5M := TransitiveModel.prod_mem h1M hP4M
  refine ⟨TransitiveModel.prod_mem hCdM hP5M,
    hComb hCdM hP5M hCd1 (hComb h1M hP4M (hasInjectionIn_refl h1M)
      (hComb hCAM hP3M hCA1 (hComb hCAM hP2M hCA1
        (hComb hCSM hP1M hCS1 (hComb h1M hW (hasInjectionIn_refl h1M) hW1)))))⟩

/-- Two `leftSepBasePoset M` conditions with distinguished points `(p, α)` and `(q, β)` are
isomorphic over `d` (fixing `D ∩ d` pointwise, preserving `limitOrdsOmega2 M`, `B1`, `B2`, and
sending `α ↦ β`). -/
def LeftSepBaseIsomOver (M : Set ZFSet.{u}) [TransitiveModel M]
    (d p α q β : ZFSet.{u}) : Prop :=
  ∃ Dp Bp1 Bp2, p = ZFSet.pair Dp (ZFSet.pair Bp1 Bp2) ∧ IsLeftSepBaseCond M Dp Bp1 Bp2 ∧
  ∃ Dq Bq1 Bq2, q = ZFSet.pair Dq (ZFSet.pair Bq1 Bq2) ∧ IsLeftSepBaseCond M Dq Bq1 Bq2 ∧
  ∃ φ ∈ M, IsBijection Dp Dq φ ∧
    (∀ r ∈ Dp, r ∈ d → r ∈ Dq ∧ apply φ r = r) ∧
    (∀ r ∈ Dq, r ∈ d → r ∈ Dp) ∧
    (∀ x ∈ Dp, x ∈ limitOrdsOmega2 M ↔ apply φ x ∈ limitOrdsOmega2 M) ∧
    (∀ x ∈ Dp, ∀ k ∈ ZFSet.omega, ∀ z ∈ Dp,
      z ∈ apply Bp1 (ZFSet.pair x k) ↔ apply φ z ∈ apply Bq1 (ZFSet.pair (apply φ x) k)) ∧
    (∀ x ∈ Dp, ∀ k ∈ ZFSet.omega, ∀ z ∈ Dp,
      z ∈ apply Bp2 (ZFSet.pair x k) ↔ apply φ z ∈ apply Bq2 (ZFSet.pair (apply φ x) k)) ∧
    ZFSet.pair α β ∈ φ

lemma leftSepBaseIsomOver_refl {d p α : ZFSet.{u}}
    (hp : p ∈ (leftSepBasePoset M).P)
    (hα : ∃ D B1 B2, p = ZFSet.pair D (ZFSet.pair B1 B2) ∧ α ∈ D) :
    LeftSepBaseIsomOver M d p α p α := by
  obtain ⟨D, B1, B2, rfl, hCond⟩ := mem_leftSepBasePoset_P.mp hp
  obtain ⟨D', B1', B2', hEq, hαD'⟩ := hα
  obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
  obtain ⟨hDM, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hCond.1
  let idD := ZFSet.sep (fun pr => ∃ x ∈ D, pr = ZFSet.pair x x) (ZFSet.prod D D)
  have hidM : idD ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ x ∈ ρ 1, ρ 0 = ZFSet.pair x x) :=
      PureDelta0.bex 1 (PureDelta0.isPair 0 0 1)
    have hD1 := hRaw.toDefinable1 (M := M) [D] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hDM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hDM hDM)
  have hidFunc : ZFSet.IsFunc D D idD := ⟨ZFSet.sep_subset, fun x hx =>
    ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩, x, hx, rfl⟩, fun y hy => by
      obtain ⟨_, x', _, hE⟩ := ZFSet.mem_sep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE; rfl⟩⟩
  have hidApp : ∀ x ∈ D, apply idD x = x := fun x hx =>
    apply_eq_of_mem (isFunction_of_isFunc hidFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩, x, hx, rfl⟩)
  have hidBij : IsBijection D D idD :=
    ⟨⟨hidFunc, fun x1 _ x2 _ y _ h1 h2 => by
      obtain ⟨_, a1, _, hE1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, a2, _, hE2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨rfl, hY⟩ := ZFSet.pair_inj.mp hE2; exact hY⟩,
     ⟨hidFunc, fun y hy =>
       ⟨y, hy, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hy⟩, y, hy, rfl⟩⟩⟩⟩
  refine ⟨D, B1, B2, rfl, hCond, D, B1, B2, rfl, hCond, idD, hidM, hidBij,
    fun r hr _ => ⟨hr, hidApp r hr⟩, fun _ hr _ => hr,
    fun x hx => by rw [hidApp x hx],
    fun x hx k _ z hz => by rw [hidApp x hx, hidApp z hz],
    fun x hx k _ z hz => by rw [hidApp x hx, hidApp z hz],
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαD', hαD'⟩, α, hαD', rfl⟩⟩

lemma leftSepBaseIsomOver_symm {d p α q β : ZFSet.{u}}
    (h : LeftSepBaseIsomOver M d p α q β) : LeftSepBaseIsomOver M d q β p α := by
  obtain ⟨Dp, Bp1, Bp2, rfl, hCP, Dq, Bq1, Bq2, rfl, hCQ, φ, hφM, hBij, hF1, hF2, hE, hB1, hB2,
    hαβ⟩ := h
  obtain ⟨hDpM, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hCP.1
  obtain ⟨hDqM, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hCQ.1
  let ψ := ZFSet.sep (fun pr => ∃ y ∈ Dq, ∃ x ∈ Dp, ZFSet.pair x y ∈ φ ∧ pr = ZFSet.pair y x)
    (ZFSet.prod Dq Dp)
  have hψM : ψ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ y ∈ ρ 1, ∃ x ∈ ρ 2, ZFSet.pair x y ∈ ρ 3 ∧ ρ 0 = ZFSet.pair y x) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 5).and
        (PureDelta0.isPair 1 0 2)))
    have hD1 := hRaw.toDefinable1 (M := M) [Dq, Dp, φ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hDqM hDpM)
  have hψMem : ∀ y ∈ Dq, ∀ x ∈ Dp, ZFSet.pair y x ∈ ψ ↔ ZFSet.pair x y ∈ φ := fun y hy x hx => by
    rw [ZFSet.mem_sep]
    refine ⟨fun ⟨_, y', _, x', _, hxy, hEq⟩ => ?_, fun hxy =>
      ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hx⟩, y, hy, x, hx, hxy, rfl⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hxy
  have hψFunc : ZFSet.IsFunc Dq Dp ψ := ⟨ZFSet.sep_subset, fun y hy => by
    obtain ⟨x, hx, hxy⟩ := hBij.2.2 y hy
    refine ⟨x, (hψMem y hy x hx).mpr hxy, fun x' hx' => ?_⟩
    have hx'P := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hx')).2
    exact hBij.1.2 x' hx'P x hx y hy ((hψMem y hy x' hx'P).mp hx') hxy⟩
  have hψBij : IsBijection Dq Dp ψ :=
    ⟨⟨hψFunc, fun y1 hy1 y2 hy2 x hx h1 h2 =>
      (isFunction_of_isFunc hBij.1.1).2 x y1 y2 ((hψMem y1 hy1 x hx).mp h1)
        ((hψMem y2 hy2 x hx).mp h2)⟩,
     ⟨hψFunc, fun x hx =>
      ⟨apply φ x, apply_mem_codomain hBij.1.1 hx,
        (hψMem _ (apply_mem_codomain hBij.1.1 hx) x hx).mpr
        (pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hx))⟩⟩⟩
  have hφψ : ∀ y ∈ Dq, apply φ (apply ψ y) = y := fun y hy => by
    have hP := pair_apply_mem (isFunction_of_isFunc hψFunc) (dom_eq_of_isFunc hψFunc ▸ hy)
    exact apply_eq_of_mem (isFunction_of_isFunc hBij.1.1)
      ((hψMem y hy _ (apply_mem_codomain hψFunc hy)).mp hP)
  have hαP : α ∈ Dp := (ZFSet.pair_mem_prod.mp (hBij.1.1.1 hαβ)).1
  have hβQ : β ∈ Dq := (ZFSet.pair_mem_prod.mp (hBij.1.1.1 hαβ)).2
  refine ⟨Dq, Bq1, Bq2, rfl, hCQ, Dp, Bp1, Bp2, rfl, hCP, ψ, hψM, hψBij,
    fun r hr hd => ⟨hF2 r hr hd, apply_eq_of_mem (isFunction_of_isFunc hψFunc)
      ((hψMem r hr r (hF2 r hr hd)).mpr (by
        have hP := pair_apply_mem (isFunction_of_isFunc hBij.1.1)
          (dom_eq_of_isFunc hBij.1.1 ▸ hF2 r hr hd)
        rwa [(hF1 r (hF2 r hr hd) hd).2] at hP))⟩,
    fun r hr hd => (hF1 r hr hd).1,
    fun y hy => by
      have := hE (apply ψ y) (apply_mem_codomain hψFunc hy)
      rw [hφψ y hy] at this; exact this.symm,
    fun y hy k hk w hw => by
      have := hB1 (apply ψ y) (apply_mem_codomain hψFunc hy) k hk (apply ψ w)
        (apply_mem_codomain hψFunc hw)
      rw [hφψ y hy, hφψ w hw] at this; exact this.symm,
    fun y hy k hk w hw => by
      have := hB2 (apply ψ y) (apply_mem_codomain hψFunc hy) k hk (apply ψ w)
        (apply_mem_codomain hψFunc hw)
      rw [hφψ y hy, hφψ w hw] at this; exact this.symm,
    (hψMem β hβQ α hαP).mpr hαβ⟩

lemma leftSepBaseIsomOver_trans {d p α q β r γ : ZFSet.{u}}
    (h1 : LeftSepBaseIsomOver M d p α q β) (h2 : LeftSepBaseIsomOver M d q β r γ) :
    LeftSepBaseIsomOver M d p α r γ := by
  obtain ⟨Dp, Bp1, Bp2, rfl, hCP, Dq, Bq1, Bq2, rfl, hCQ, φ1, hφ1M, hBij1, hF1a, hF1b, hE1, hB1a,
    hB2a, hαβ⟩ := h1
  obtain ⟨Dq', Bq1', Bq2', hEqQ, _, Dr, Br1, Br2, rfl, hCR, φ2, hφ2M, hBij2, hF2a, hF2b, hE2, hB1b,
    hB2b, hβγ⟩ := h2
  obtain ⟨rfl, hEqB⟩ := ZFSet.pair_inj.mp hEqQ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqB
  obtain ⟨hDpM, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hCP.1
  obtain ⟨hDqM, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hCQ.1
  obtain ⟨hDrM, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hCR.1
  let φ := ZFSet.sep (fun pr => ∃ x ∈ Dp, ∃ y ∈ Dq, ∃ z ∈ Dr,
      ZFSet.pair x y ∈ φ1 ∧ ZFSet.pair y z ∈ φ2 ∧ pr = ZFSet.pair x z) (ZFSet.prod Dp Dr)
  have hφM : φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ∃ z ∈ ρ 3,
          ZFSet.pair x y ∈ ρ 4 ∧ ZFSet.pair y z ∈ ρ 5 ∧ ρ 0 = ZFSet.pair x z) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.pair_mem 2 1 7).and ((PureDelta0.pair_mem 1 0 8).and
          (PureDelta0.isPair 2 0 3)))))
    have hD1 := hRaw.toDefinable1 (M := M) [Dp, Dq, Dr, φ1, φ2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hDpM hDrM)
  have hφFunc : ZFSet.IsFunc Dp Dr φ := ⟨ZFSet.sep_subset, fun x hx => by
    have h1P := pair_apply_mem (isFunction_of_isFunc hBij1.1.1) (dom_eq_of_isFunc hBij1.1.1 ▸ hx)
    have hyQ := apply_mem_codomain hBij1.1.1 hx
    have h2P := pair_apply_mem (isFunction_of_isFunc hBij2.1.1) (dom_eq_of_isFunc hBij2.1.1 ▸ hyQ)
    have hzR := apply_mem_codomain hBij2.1.1 hyQ
    refine ⟨apply φ2 (apply φ1 x), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hzR⟩,
      x, hx, apply φ1 x, hyQ, _, hzR, h1P, h2P, rfl⟩, fun z' hz' => ?_⟩
    obtain ⟨_, x', _, y', _, z1, _, h1', h2', hE⟩ := ZFSet.mem_sep.mp hz'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
    have hyEq : y' = apply φ1 x := (isFunction_of_isFunc hBij1.1.1).2 x y' _ h1' h1P
    rw [hyEq] at h2'
    exact (isFunction_of_isFunc hBij2.1.1).2 (apply φ1 x) z' _ h2' h2P⟩
  have hφApp : ∀ x ∈ Dp, apply φ x = apply φ2 (apply φ1 x) := fun x hx => by
    have h1P := pair_apply_mem (isFunction_of_isFunc hBij1.1.1) (dom_eq_of_isFunc hBij1.1.1 ▸ hx)
    have hyQ := apply_mem_codomain hBij1.1.1 hx
    have h2P := pair_apply_mem (isFunction_of_isFunc hBij2.1.1) (dom_eq_of_isFunc hBij2.1.1 ▸ hyQ)
    exact apply_eq_of_mem (isFunction_of_isFunc hφFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hx, apply_mem_codomain hBij2.1.1 hyQ⟩,
        x, hx, apply φ1 x, hyQ, _, apply_mem_codomain hBij2.1.1 hyQ, h1P, h2P, rfl⟩)
  have hφBij : IsBijection Dp Dr φ :=
    ⟨⟨hφFunc, fun x1 hx1 x2 hx2 z hz h1' h2' => by
      obtain ⟨_, _, _, y1, hy1, _, _, ha1, hb1, hE1'⟩ := ZFSet.mem_sep.mp h1'
      obtain ⟨_, _, _, y2, hy2, _, _, ha2, hb2, hE2'⟩ := ZFSet.mem_sep.mp h2'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1'
      obtain ⟨rfl, hZ⟩ := ZFSet.pair_inj.mp hE2'
      have hyEq := hBij2.1.2 y1 hy1 y2 hy2 z hz hb1 (hZ ▸ hb2)
      exact hBij1.1.2 x1 hx1 x2 hx2 y1 hy1 ha1 (hyEq ▸ ha2)⟩,
     ⟨hφFunc, fun z hz => by
      obtain ⟨y, hy, hyz⟩ := hBij2.2.2 z hz
      obtain ⟨x, hx, hxy⟩ := hBij1.2.2 y hy
      exact ⟨x, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hz⟩, x, hx, y, hy, z, hz, hxy,
        hyz, rfl⟩⟩⟩⟩
  have hαP := (ZFSet.pair_mem_prod.mp (hBij1.1.1.1 hαβ)).1
  have hβQ := (ZFSet.pair_mem_prod.mp (hBij1.1.1.1 hαβ)).2
  have hγR := (ZFSet.pair_mem_prod.mp (hBij2.1.1.1 hβγ)).2
  refine ⟨Dp, Bp1, Bp2, rfl, hCP, Dr, Br1, Br2, rfl, hCR, φ, hφM, hφBij,
    fun x hx hd => by
      obtain ⟨hxQ, hEq1⟩ := hF1a x hx hd
      obtain ⟨hxR, hEq2⟩ := hF2a x hxQ hd
      exact ⟨hxR, by rw [hφApp x hx, hEq1, hEq2]⟩,
    fun x hx hd => hF1b x (hF2b x hx hd) hd,
    fun x hx =>
      by rw [hφApp x hx]; exact (hE1 x hx).trans (hE2 (apply φ1 x)
      (apply_mem_codomain hBij1.1.1 hx)),
    fun x hx k hk z hz => by
      rw [hφApp x hx, hφApp z hz]
      exact (hB1a x hx k hk z hz).trans
        (hB1b (apply φ1 x) (apply_mem_codomain hBij1.1.1 hx) k hk (apply φ1 z)
          (apply_mem_codomain hBij1.1.1 hz)),
    fun x hx k hk z hz => by
      rw [hφApp x hx, hφApp z hz]
      exact (hB2a x hx k hk z hz).trans
        (hB2b (apply φ1 x) (apply_mem_codomain hBij1.1.1 hx) k hk (apply φ1 z)
          (apply_mem_codomain hBij1.1.1 hz)),
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαP, hγR⟩, α, hαP, β, hβQ, γ, hγR, hαβ, hβγ, rfl⟩⟩

lemma definable_leftSepBaseIsomOver :
    DefinablePred M (fun ρ => LeftSepBaseIsomOver M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem aleph2In_mem
  have hBM : leftSepBaseSpace M ∈ M := leftSepBaseSpace_mem
  have hEM : limitOrdsOmega2 M ∈ M := limitOrdsOmega2_mem
  have hL0 := definable2_isLeftSepBase (M := M) (TransitiveModel.empty_mem M)
  have hLE := definable2_isLeftSepBase (M := M) hEM
  -- Vars of `hBodyRaw`:
  -- 0=φ, 1=Bq2, 2=Bq1, 3=Dq, 4=Bp2, 5=Bp1, 6=Dp, 7=d, 8=p, 9=α, 10=q, 11=β, 12=ω, 13=E.
  have hBodyRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ((∀ pr ∈ ρ 0, ∃ x ∈ ρ 6, ∃ y ∈ ρ 3, pr = ZFSet.pair x y) ∧
       (∀ x ∈ ρ 6, ∃ y ∈ ρ 3, ZFSet.pair x y ∈ ρ 0 ∧
         ∀ y' ∈ ρ 3, ZFSet.pair x y' ∈ ρ 0 → y' = y) ∧
       (∀ x1 ∈ ρ 6, ∀ x2 ∈ ρ 6, ∀ y ∈ ρ 3,
         ZFSet.pair x1 y ∈ ρ 0 → ZFSet.pair x2 y ∈ ρ 0 → x1 = x2) ∧
       (∀ y ∈ ρ 3, ∃ x ∈ ρ 6, ZFSet.pair x y ∈ ρ 0)) ∧
      (∀ r ∈ ρ 6, r ∈ ρ 7 → r ∈ ρ 3 ∧ ZFSet.pair r r ∈ ρ 0) ∧
      (∀ r ∈ ρ 3, r ∈ ρ 7 → r ∈ ρ 6) ∧
      (∀ x ∈ ρ 6, ∀ y ∈ ρ 3, ZFSet.pair x y ∈ ρ 0 →
        (x ∈ ρ 13 → y ∈ ρ 13) ∧ (y ∈ ρ 13 → x ∈ ρ 13)) ∧
      (∀ x ∈ ρ 6, ∀ y ∈ ρ 3, ZFSet.pair x y ∈ ρ 0 → ∀ k ∈ ρ 12,
        ∀ p1 ∈ dom (ρ 5), p1 = ZFSet.pair x k → ∀ U1 ∈ ran (ρ 5), ZFSet.pair p1 U1 ∈ ρ 5 →
        ∀ p2 ∈ dom (ρ 2), p2 = ZFSet.pair y k → ∀ U2 ∈ ran (ρ 2), ZFSet.pair p2 U2 ∈ ρ 2 →
        ∀ z ∈ ρ 6, ∀ w ∈ ρ 3, ZFSet.pair z w ∈ ρ 0 → (z ∈ U1 → w ∈ U2) ∧ (w ∈ U2 → z ∈ U1)) ∧
      (∀ x ∈ ρ 6, ∀ y ∈ ρ 3, ZFSet.pair x y ∈ ρ 0 → ∀ k ∈ ρ 12,
        ∀ p1 ∈ dom (ρ 4), p1 = ZFSet.pair x k → ∀ U1 ∈ ran (ρ 4), ZFSet.pair p1 U1 ∈ ρ 4 →
        ∀ p2 ∈ dom (ρ 1), p2 = ZFSet.pair y k → ∀ U2 ∈ ran (ρ 1), ZFSet.pair p2 U2 ∈ ρ 1 →
        ∀ z ∈ ρ 6, ∀ w ∈ ρ 3, ZFSet.pair z w ∈ ρ 0 → (z ∈ U1 → w ∈ U2) ∧ (w ∈ U2 → z ∈ U1)) ∧
      ZFSet.pair (ρ 9) (ρ 11) ∈ ρ 0) :=
    (((PureDelta0.ball 0 (PureDelta0.bex 7 (PureDelta0.bex 5 (PureDelta0.isPair 1 0 2)))).and
      ((PureDelta0.ball 6 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 2).and
        (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 0 1)))))).and
      ((PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 5
        ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.pair_mem 1 0 3).imp
          (PureDelta0.eq 2 1)))))).and
      (PureDelta0.ball 3 (PureDelta0.bex 7 (PureDelta0.pair_mem 0 1 2)))))).and
    ((PureDelta0.ball 6 ((PureDelta0.mem 0 8).imp
      ((PureDelta0.mem 0 4).and (PureDelta0.pair_mem 0 0 1)))).and
    ((PureDelta0.ball 3 ((PureDelta0.mem 0 8).imp (PureDelta0.mem 0 7))).and
    ((PureDelta0.ball 6 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 2).imp
      (((PureDelta0.mem 1 15).imp (PureDelta0.mem 0 15)).and
       ((PureDelta0.mem 0 15).imp (PureDelta0.mem 1 15)))))).and
    ((PureDelta0.ball 6 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 2).imp
      (PureDelta0.ball 14 (PureDelta0.ball_dom 8 ((PureDelta0.isPair 3 1 0).imp
        (PureDelta0.ball_ran 9 ((PureDelta0.pair_mem 1 0 10).imp
          (PureDelta0.ball_dom 7 ((PureDelta0.isPair 4 3 0).imp
            (PureDelta0.ball_ran 8 ((PureDelta0.pair_mem 1 0 9).imp
              (PureDelta0.ball 13 (PureDelta0.ball 11 ((PureDelta0.pair_mem 1 0 9).imp
                (((PureDelta0.mem 1 4).imp (PureDelta0.mem 0 2)).and
                 ((PureDelta0.mem 0 2).imp (PureDelta0.mem 1 4)))))))))))))))))).and
    ((PureDelta0.ball 6 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 2).imp
      (PureDelta0.ball 14 (PureDelta0.ball_dom 7 ((PureDelta0.isPair 3 1 0).imp
        (PureDelta0.ball_ran 8 ((PureDelta0.pair_mem 1 0 9).imp
          (PureDelta0.ball_dom 6 ((PureDelta0.isPair 4 3 0).imp
            (PureDelta0.ball_ran 7 ((PureDelta0.pair_mem 1 0 8).imp
              (PureDelta0.ball 13 (PureDelta0.ball 11 ((PureDelta0.pair_mem 1 0 9).imp
                (((PureDelta0.mem 1 4).imp (PureDelta0.mem 0 2)).and
                 ((PureDelta0.mem 0 2).imp (PureDelta0.mem 1 4)))))))))))))))))).and
    (PureDelta0.pair_mem 9 11 0)))))))
  have hBodyDef := (((hBodyRaw.toDefinablePred (M := M)).reindex
    (fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8
         | 7 => 9 | 8 => 10 | 9 => 11 | 10 => 12 | 11 => 13 | 12 => 0 | 13 => 1 | n => n)).spec
    hW).spec hEM
  have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  refine (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
    (DefinablePred.bex_const hT hBM (DefinablePred.bex_const hT hCM
      (DefinablePred.bex_const hT hBM (DefinablePred.bex_const hT hBM
        ((hTriple.reindex (fun | 0 => 7 | 1 => 5 | 2 => 4 | 3 => 3 | n => n)).and
        ((hTriple.reindex (fun | 0 => 9 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
        ((hL0.reindex (fun | 0 => 5 | 1 => 4 | n => n)).and
        ((hLE.reindex (fun | 0 => 5 | 1 => 3 | n => n)).and
        ((hL0.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
        ((hLE.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        (DefinablePred.ex hBodyDef))))))))))))).of_iff fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, LeftSepBaseIsomOver]
  have hIffBody : ∀ {Dp Bp1 Bp2 Dq Bq1 Bq2 φ : ZFSet.{u}},
      IsLeftSepBaseCond M Dp Bp1 Bp2 → IsLeftSepBaseCond M Dq Bq1 Bq2 →
      ((((∀ pr ∈ φ, ∃ x ∈ Dp, ∃ y ∈ Dq, pr = ZFSet.pair x y) ∧
         (∀ x ∈ Dp, ∃ y ∈ Dq, ZFSet.pair x y ∈ φ ∧ ∀ y' ∈ Dq, ZFSet.pair x y' ∈ φ → y' = y) ∧
         (∀ x1 ∈ Dp, ∀ x2 ∈ Dp, ∀ y ∈ Dq, ZFSet.pair x1 y ∈ φ → ZFSet.pair x2 y ∈ φ → x1 = x2) ∧
         (∀ y ∈ Dq, ∃ x ∈ Dp, ZFSet.pair x y ∈ φ)) ∧
        (∀ r ∈ Dp, r ∈ ρ 0 → r ∈ Dq ∧ ZFSet.pair r r ∈ φ) ∧
        (∀ r ∈ Dq, r ∈ ρ 0 → r ∈ Dp) ∧
        (∀ x ∈ Dp, ∀ y ∈ Dq, ZFSet.pair x y ∈ φ →
          (x ∈ limitOrdsOmega2 M → y ∈ limitOrdsOmega2 M) ∧
          (y ∈ limitOrdsOmega2 M → x ∈ limitOrdsOmega2 M)) ∧
        (∀ x ∈ Dp, ∀ y ∈ Dq, ZFSet.pair x y ∈ φ → ∀ k ∈ ZFSet.omega,
          ∀ p1 ∈ dom Bp1, p1 = ZFSet.pair x k → ∀ U1 ∈ ran Bp1, ZFSet.pair p1 U1 ∈ Bp1 →
          ∀ p2 ∈ dom Bq1, p2 = ZFSet.pair y k → ∀ U2 ∈ ran Bq1, ZFSet.pair p2 U2 ∈ Bq1 →
          ∀ z ∈ Dp, ∀ w ∈ Dq, ZFSet.pair z w ∈ φ → (z ∈ U1 → w ∈ U2) ∧ (w ∈ U2 → z ∈ U1)) ∧
        (∀ x ∈ Dp, ∀ y ∈ Dq, ZFSet.pair x y ∈ φ → ∀ k ∈ ZFSet.omega,
          ∀ p1 ∈ dom Bp2, p1 = ZFSet.pair x k → ∀ U1 ∈ ran Bp2, ZFSet.pair p1 U1 ∈ Bp2 →
          ∀ p2 ∈ dom Bq2, p2 = ZFSet.pair y k → ∀ U2 ∈ ran Bq2, ZFSet.pair p2 U2 ∈ Bq2 →
          ∀ z ∈ Dp, ∀ w ∈ Dq, ZFSet.pair z w ∈ φ → (z ∈ U1 → w ∈ U2) ∧ (w ∈ U2 → z ∈ U1)) ∧
        ZFSet.pair (ρ 2) (ρ 4) ∈ φ) ↔
       (IsBijection Dp Dq φ ∧
        (∀ r ∈ Dp, r ∈ ρ 0 → r ∈ Dq ∧ apply φ r = r) ∧
        (∀ r ∈ Dq, r ∈ ρ 0 → r ∈ Dp) ∧
        (∀ x ∈ Dp, x ∈ limitOrdsOmega2 M ↔ apply φ x ∈ limitOrdsOmega2 M) ∧
        (∀ x ∈ Dp, ∀ k ∈ ZFSet.omega, ∀ z ∈ Dp,
          z ∈ apply Bp1 (ZFSet.pair x k) ↔ apply φ z ∈ apply Bq1 (ZFSet.pair (apply φ x) k)) ∧
        (∀ x ∈ Dp, ∀ k ∈ ZFSet.omega, ∀ z ∈ Dp,
          z ∈ apply Bp2 (ZFSet.pair x k) ↔ apply φ z ∈ apply Bq2 (ZFSet.pair (apply φ x) k)) ∧
        ZFSet.pair (ρ 2) (ρ 4) ∈ φ)) := by
    intro Dp Bp1 Bp2 Dq Bq1 Bq2 φ hCP hCQ
    have hBijIff : ((∀ pr ∈ φ, ∃ x ∈ Dp, ∃ y ∈ Dq, pr = ZFSet.pair x y) ∧
        (∀ x ∈ Dp, ∃ y ∈ Dq, ZFSet.pair x y ∈ φ ∧ ∀ y' ∈ Dq, ZFSet.pair x y' ∈ φ → y' = y) ∧
        (∀ x1 ∈ Dp, ∀ x2 ∈ Dp, ∀ y ∈ Dq, ZFSet.pair x1 y ∈ φ → ZFSet.pair x2 y ∈ φ → x1 = x2) ∧
        (∀ y ∈ Dq, ∃ x ∈ Dp, ZFSet.pair x y ∈ φ)) ↔ IsBijection Dp Dq φ := by
      constructor
      · rintro ⟨h1, h2, h3, h4⟩
        have hF : ZFSet.IsFunc Dp Dq φ := ⟨fun pr hpr => by
          obtain ⟨x, hx, y, hy, rfl⟩ := h1 pr hpr; exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩,
          fun x hx => let ⟨y, hy, hxy, hU⟩ := h2 x hx; ⟨y, hxy, fun y' hy' =>
            hU y' (ZFSet.pair_mem_prod.mp (let ⟨a, ha, b, hb, hE⟩ := h1 _ hy';
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)).2 hy'⟩⟩
        exact ⟨⟨hF, h3⟩, ⟨hF, h4⟩⟩
      · intro hB
        exact ⟨fun pr hpr => ZFSet.mem_prod.mp (hB.1.1.1 hpr),
          fun x hx => let ⟨y, hxy, hU⟩ := hB.1.1.2 x hx;
            ⟨y, (ZFSet.pair_mem_prod.mp (hB.1.1.1 hxy)).2, hxy, fun y' _ hy' => hU y' hy'⟩,
          hB.1.2, hB.2.2⟩
    constructor
    · rintro ⟨hB, hF1, hF2, hE, hB1, hB2, hαβ⟩
      have hBij := hBijIff.mp hB
      have hAppP : ∀ x ∈ Dp, ZFSet.pair x (apply φ x) ∈ φ := fun x hx =>
        pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hx)
      refine ⟨hBij, fun r hr hd => ⟨(hF1 r hr hd).1,
          apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) (hF1 r hr hd).2⟩,
        hF2, fun x hx =>
          let h := hE x hx _ (apply_mem_codomain hBij.1.1 hx) (hAppP x hx); ⟨h.1, h.2⟩,
        fun x hx k hk z hz => ?_, fun x hx k hk z hz => ?_, hαβ⟩
      · have h1 := pair_apply_mem (isFunction_of_isFunc hCP.2.2.2.1.1)
          (dom_eq_of_isFunc hCP.2.2.2.1.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩)
        have h2 := pair_apply_mem (isFunction_of_isFunc hCQ.2.2.2.1.1)
          (dom_eq_of_isFunc hCQ.2.2.2.1.1 ▸ ZFSet.pair_mem_prod.mpr
            ⟨apply_mem_codomain hBij.1.1 hx, hk⟩)
        have h := hB1 x hx _ (apply_mem_codomain hBij.1.1 hx) (hAppP x hx) k hk
          _ (mem_dom.mpr ⟨_, h1⟩) rfl _ (mem_ran.mpr ⟨_, h1⟩) h1
          _ (mem_dom.mpr ⟨_, h2⟩) rfl _ (mem_ran.mpr ⟨_, h2⟩) h2
          z hz _ (apply_mem_codomain hBij.1.1 hz) (hAppP z hz)
        exact ⟨h.1, h.2⟩
      · have h1 := pair_apply_mem (isFunction_of_isFunc hCP.2.2.2.2.1)
          (dom_eq_of_isFunc hCP.2.2.2.2.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩)
        have h2 := pair_apply_mem (isFunction_of_isFunc hCQ.2.2.2.2.1)
          (dom_eq_of_isFunc hCQ.2.2.2.2.1 ▸ ZFSet.pair_mem_prod.mpr
            ⟨apply_mem_codomain hBij.1.1 hx, hk⟩)
        have h := hB2 x hx _ (apply_mem_codomain hBij.1.1 hx) (hAppP x hx) k hk
          _ (mem_dom.mpr ⟨_, h1⟩) rfl _ (mem_ran.mpr ⟨_, h1⟩) h1
          _ (mem_dom.mpr ⟨_, h2⟩) rfl _ (mem_ran.mpr ⟨_, h2⟩) h2
          z hz _ (apply_mem_codomain hBij.1.1 hz) (hAppP z hz)
        exact ⟨h.1, h.2⟩
    · rintro ⟨hBij, hF1, hF2, hE, hB1, hB2, hαβ⟩
      refine ⟨hBijIff.mpr hBij, fun r hr hd => ⟨(hF1 r hr hd).1, by
          have hP := pair_apply_mem (isFunction_of_isFunc hBij.1.1)
            (dom_eq_of_isFunc hBij.1.1 ▸ hr)
          rwa [(hF1 r hr hd).2] at hP⟩,
        hF2, fun x hx y _ hxy => by
          rw [← apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hxy]
          exact ⟨(hE x hx).mp, (hE x hx).mpr⟩,
        fun x hx y _ hxy k hk p1 _ hp1 U1 _ hU1 p2 _ hp2 U2 _ hU2 z hz w _ hzw => by
          rw [hp1] at hU1; rw [hp2] at hU2
          have hyEq := apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hxy
          have hwEq := apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hzw
          rw [← apply_eq_of_mem (isFunction_of_isFunc hCP.2.2.2.1.1) hU1,
            ← apply_eq_of_mem (isFunction_of_isFunc hCQ.2.2.2.1.1) hU2, ← hyEq, ← hwEq]
          exact ⟨(hB1 x hx k hk z hz).mp, (hB1 x hx k hk z hz).mpr⟩,
        fun x hx y _ hxy k hk p1 _ hp1 U1 _ hU1 p2 _ hp2 U2 _ hU2 z hz w _ hzw => by
          rw [hp1] at hU1; rw [hp2] at hU2
          have hyEq := apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hxy
          have hwEq := apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hzw
          rw [← apply_eq_of_mem (isFunction_of_isFunc hCP.2.2.2.2.1) hU1,
            ← apply_eq_of_mem (isFunction_of_isFunc hCQ.2.2.2.2.1) hU2, ← hyEq, ← hwEq]
          exact ⟨(hB2 x hx k hk z hz).mp, (hB2 x hx k hk z hz).mpr⟩, hαβ⟩
  constructor
  · rintro ⟨Dp, hDp, Bp1, hBp1, Bp2, hBp2, Dq, hDq, Bq1, hBq1, Bq2, hBq2,
      hpEq, hqEq, hL1, hL2, hL3, hL4, φ, hφM, hBody⟩
    have hCP : IsLeftSepBaseCond M Dp Bp1 Bp2 := ⟨hDp, hT hBM hBp1, hT hBM hBp2, hL1, hL2⟩
    have hCQ : IsLeftSepBaseCond M Dq Bq1 Bq2 := ⟨hDq, hT hBM hBq1, hT hBM hBq2, hL3, hL4⟩
    exact ⟨Dp, Bp1, Bp2, hpEq, hCP, Dq, Bq1, Bq2, hqEq, hCQ, φ, hφM, (hIffBody hCP hCQ).mp hBody⟩
  · rintro ⟨Dp, Bp1, Bp2, hpEq, hCP, Dq, Bq1, Bq2, hqEq, hCQ, φ, hφM, hBody⟩
    exact ⟨Dp, hCP.1, Bp1, mem_leftSepBaseSpace_of_isLeftSepBase hCP.1 hCP.2.1 hCP.2.2.2.1,
      Bp2, mem_leftSepBaseSpace_of_isLeftSepBase hCP.1 hCP.2.2.1 hCP.2.2.2.2,
      Dq, hCQ.1, Bq1, mem_leftSepBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.1 hCQ.2.2.2.1,
      Bq2, mem_leftSepBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.2.1 hCQ.2.2.2.2,
      hpEq, hqEq, hCP.2.2.2.1, hCP.2.2.2.2, hCQ.2.2.2.1, hCQ.2.2.2.2,
      φ, hφM, (hIffBody hCP hCQ).mpr hBody⟩

/-- Canonical code relation `LeftSepBaseHasCode M d p α n c`: `c ∈ leftSepBaseCodeSpace M d` is the
unique order-collapsed code of `(p, α, n)` over `d` (with `p = (D, (B1, B2))` and `α ∈ D \ d`). -/
def LeftSepBaseHasCode (M : Set ZFSet.{u}) [TransitiveModel M]
    (d p α n c : ZFSet.{u}) : Prop :=
  ∃ D B1 B2, p = ZFSet.pair D (ZFSet.pair B1 B2) ∧ IsLeftSepBaseCond M D B1 B2 ∧
  α ∈ D ∧ α ∉ d ∧ n ∈ ZFSet.omega ∧
  ∃ R θ B1c B2c Ec αc,
    c = ZFSet.pair R (ZFSet.pair θ (ZFSet.pair B1c (ZFSet.pair B2c
      (ZFSet.pair Ec (ZFSet.pair αc n))))) ∧
    c ∈ leftSepBaseCodeSpace M d ∧
    R = D ∩ d ∧
    ∃ ψ ∈ M,
      let C := ZFSet.prod R {zfNat.{u} 0} ∪ ZFSet.prod θ {zfNat.{u} 1}
      IsBijection D C ψ ∧
      (∀ r ∈ R, apply ψ r = ZFSet.pair r (zfNat.{u} 0)) ∧
      (∀ x ∈ D, x ∉ d → ∃ ξ ∈ θ, apply ψ x = ZFSet.pair ξ (zfNat.{u} 1)) ∧
      (∀ x ∈ D, x ∉ d → ∀ y ∈ D, y ∉ d → ∀ ξ1 ∈ θ, ∀ ξ2 ∈ θ,
        apply ψ x = ZFSet.pair ξ1 (zfNat.{u} 1) →
        apply ψ y = ZFSet.pair ξ2 (zfNat.{u} 1) → (x ∈ y ↔ ξ1 ∈ ξ2)) ∧
      (apply ψ α = ZFSet.pair αc (zfNat.{u} 1)) ∧
      (∀ z, z ∈ Ec ↔ ∃ x ∈ D, x ∈ limitOrdsOmega2 M ∧ z = apply ψ x) ∧
      ZFSet.IsFunc (ZFSet.prod C ZFSet.omega) (TransitiveModel.powersetIn M C) B1c ∧
      (∀ x ∈ D, ∀ k ∈ ZFSet.omega, ∀ z ∈ D,
        z ∈ apply B1 (ZFSet.pair x k) ↔ apply ψ z ∈ apply B1c (ZFSet.pair (apply ψ x) k)) ∧
      ZFSet.IsFunc (ZFSet.prod C ZFSet.omega) (TransitiveModel.powersetIn M C) B2c ∧
      (∀ x ∈ D, ∀ k ∈ ZFSet.omega, ∀ z ∈ D,
        z ∈ apply B2 (ZFSet.pair x k) ↔ apply ψ z ∈ apply B2c (ZFSet.pair (apply ψ x) k))

end

end TopologyByExample.Forcing
