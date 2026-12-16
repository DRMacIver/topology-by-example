/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
public import TopologyByExample.Forcing.Examples.HigherSouslinGCH
public import TopologyByExample.Forcing.Layer015
public import TopologyByExample.Forcing.Layer020
public import TopologyByExample.Forcing.Layer026

/-!
# `TopologyByExample.Forcing.Layer027`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Examples.LargePowerPeakAdd
section _Consolidated_001

/-!
# Adding subsets of ℵ₂

Conditions are partial binary functions on κ × ω₂ of size at most ℵ₁.
The union of the generic filter separates any two of the κ indices.
Here we keep the preservation of ℵ₂ as a hypothesis for the final theorem.
The poset and separation proofs adapt those for Add(ω₁, κ) in
`CountablyClosedAndCardinals`, written by Gemini under the same direction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Size at most ℵ₁ inside M. -/
def SmallIn (M : Set ZFSet.{u}) [TransitiveModel M] (a : ZFSet.{u}) : Prop :=
  HasInjectionIn M a (aleph1In M)

theorem smallIn_empty : SmallIn M ∅ :=
  hasInjectionIn_of_subset (TransitiveModel.empty_mem M) (fun _ h => (ZFSet.notMem_empty _ h).elim)

theorem smallIn_of_subset {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hab : a ⊆ b) (hcb : SmallIn M b) : SmallIn M a :=
  hasInjectionIn_trans ha hb aleph1In_mem (hasInjectionIn_of_subset ha hab) hcb

theorem smallIn_of_hasSurjectionIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hsurj : HasSurjectionIn M b a) (hcb : SmallIn M b) : SmallIn M a :=
  hasInjectionIn_trans ha hb aleph1In_mem (hasInjectionIn_of_hasSurjectionIn ha hb hsurj) hcb

theorem smallIn_insert {x a : ZFSet.{u}} (hx : x ∈ M) (ha : a ∈ M)
    (hca : SmallIn M a) : SmallIn M (insert x a) := by
  rw [ZFSet.insert_eq]
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : ZFSet.omega.{u} ⊆ aleph1In M := omega_subset_alephNatIn 1
  have hX := TransitiveModel.singleton_mem hx
  exact hasInjectionIn_union_of_card aleph1In_mem isCardinalIn_aleph1In h1 hX ha
    (hasInjectionIn_trans hX hW aleph1In_mem (isCountableIn_singleton hx)
      (hasInjectionIn_of_subset hW h1)) hca

theorem definable1_smallIn : Definable1 M (SmallIn M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : aleph1In M ∈ M := aleph1In_mem
  have hD : DefinablePred M (fun ρ => ∃ f ∈ M, IsInjection (ρ 0) (aleph1In M) f) :=
    DefinablePred.ex ((Delta0Pred.isInjection hTrans hNe 2 0 1).spec hW).toDefinable
  exact hD.of_iff fun _ _ => Iff.rfl

/-- The set of partial functions of size at most ℵ₁ from `a` to `b` inside `M`. -/
def smallPartialFunsIn (M : Set ZFSet.{u}) [TransitiveModel M] (a b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun f => IsFunction f ∧ SmallIn M (dom f))
    (TransitiveModel.powersetIn M (ZFSet.prod a b))

theorem mem_smallPartialFunsIn {a b f : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    f ∈ smallPartialFunsIn M a b ↔
      f ∈ M ∧ f ⊆ ZFSet.prod a b ∧ IsFunction f ∧ SmallIn M (dom f) := by
  unfold smallPartialFunsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem ha hb)]
  tauto

theorem smallPartialFunsIn_mem {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    smallPartialFunsIn M a b ∈ M := by
  unfold smallPartialFunsIn
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun f => IsFunction f ∧ ∃ d ∈ M, d = dom f ∧ SmallIn M d) :=
    (Delta0Pred.isFunction hTrans hNe 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
        (definable1_smallIn (M := M))))
  have hP' : Definable1 M (fun f => IsFunction f ∧ SmallIn M (dom f)) := by
    refine hP.of_iff fun ρ hρ => and_congr_right fun _ => ?_
    exact ⟨fun ⟨_, _, rfl, h⟩ => h, fun h => ⟨dom (ρ 0), dom_mem (hρ 0), rfl, h⟩⟩
  exact TransitiveModel.sep_mem_of_definable hP'
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem ha hb))

/-- The forcing of partial functions of size at most ℵ₁, ordered by reverse inclusion. -/
def addOmega2Poset (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) (hκM : κ ∈ M) :
    ForcingPoset M where
  P := smallPartialFunsIn M (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2)
  le := ZFSet.sep (fun pr =>
      ∃ p ∈ smallPartialFunsIn M (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2),
      ∃ q ∈ smallPartialFunsIn M (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2),
        pr = ZFSet.pair p q ∧ q ⊆ p)
    (ZFSet.prod (smallPartialFunsIn M (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2))
      (smallPartialFunsIn M (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2)))
  one := ∅
  P_mem := smallPartialFunsIn_mem (TransitiveModel.prod_mem hκM aleph2In_mem)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hPM := smallPartialFunsIn_mem (M := M) (TransitiveModel.prod_mem hκM aleph2In_mem)
      (hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2))
    have hP : Definable1 M (fun pr =>
        ∃ p ∈ smallPartialFunsIn M (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2),
        ∃ q ∈ smallPartialFunsIn M (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2),
          pr = ZFSet.pair p q ∧ q ⊆ p) :=
      (Delta0Pred.bex_const hTrans hPM (Delta0Pred.bex_const hTrans hPM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := by
    rw [mem_smallPartialFunsIn (TransitiveModel.prod_mem hκM aleph2In_mem)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))]
    refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
    have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
    rw [hdom0]; exact smallIn_empty
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp =>
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, _, hp', _, _, heq1, hsub1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1
    obtain ⟨_, _, _, _, hr', heq2, hsub2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun x hx => hsub1 (hsub2 hx)⟩
  le_one := fun p hp => by
    have h0 : (∅ : ZFSet.{u}) ∈
        smallPartialFunsIn M (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2) := by
      rw [mem_smallPartialFunsIn (TransitiveModel.prod_mem hκM aleph2In_mem)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))]
      refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
        ?_⟩
      have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
      rw [hdom0]; exact smallIn_empty
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0⟩, p, hp, ∅, h0, rfl,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩

theorem mem_addOmega2Poset_P {κ p : ZFSet.{u}} (hκM : κ ∈ M) :
    p ∈ (addOmega2Poset M κ hκM).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2) ∧
        IsFunction p ∧ SmallIn M (dom p) :=
  mem_smallPartialFunsIn (TransitiveModel.prod_mem hκM aleph2In_mem)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))

theorem addOmega2Poset_le_iff {κ p q : ZFSet.{u}} (hκM : κ ∈ M) :
    (addOmega2Poset M κ hκM).Le p q ↔
      p ∈ (addOmega2Poset M κ hκM).P ∧ q ∈ (addOmega2Poset M κ hκM).P ∧ q ⊆ p := by
  change ZFSet.pair p q ∈ (addOmega2Poset M κ hκM).le ↔ _
  dsimp only [addOmega2Poset]; rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hq⟩, _, _, _, _, heq, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq; exact ⟨hp, hq, hsub⟩
  · rintro ⟨hp, hq, hsub⟩; exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, hsub⟩

/-- Union of two agreeing conditions in `Add(ω₂, κ)` witnesses compatibility. -/
theorem addOmega2Poset_union_compat {κ p₁ p₂ : ZFSet.{u}} (hκM : κ ∈ M)
    (hp₁ : p₁ ∈ (addOmega2Poset M κ hκM).P) (hp₂ : p₂ ∈ (addOmega2Poset M κ hκM).P)
    (hAgree : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ p₁ → ZFSet.pair x y₂ ∈ p₂ → y₁ = y₂) :
    (addOmega2Poset M κ hκM).Compat p₁ p₂ := by
  obtain ⟨hp₁M, hp₁Sub, hp₁Fn, hp₁Cnt⟩ := (mem_addOmega2Poset_P hκM).mp hp₁
  obtain ⟨hp₂M, hp₂Sub, hp₂Fn, hp₂Cnt⟩ := (mem_addOmega2Poset_P hκM).mp hp₂
  let r := p₁ ∪ p₂
  have hrM : r ∈ M := TransitiveModel.union_mem hp₁M hp₂M
  have hrSub : r ⊆ ZFSet.prod (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2) := fun z hz =>
    (ZFSet.mem_union.mp hz).elim (fun h => hp₁Sub h) (fun h => hp₂Sub h)
  have hrFn : IsFunction r := by
    refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (hp₁Fn.1 z) (hp₂Fn.1 z),
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
    · exact hp₁Fn.2 x y₁ y₂ h1 h2
    · exact hAgree x y₁ y₂ h1 h2
    · exact (hAgree x y₂ y₁ h2 h1).symm
    · exact hp₂Fn.2 x y₁ y₂ h1 h2
  have hrCnt : SmallIn M (dom r) := by
    have heq : dom r = dom p₁ ∪ dom p₂ := by
      ext x
      simp only [r, mem_dom, ZFSet.mem_union, exists_or]
    rw [heq]
    exact hasInjectionIn_union_of_card aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1) (dom_mem hp₁M) (dom_mem hp₂M) hp₁Cnt hp₂Cnt
  have hrP : r ∈ (addOmega2Poset M κ hκM).P :=
    (mem_addOmega2Poset_P hκM).mpr ⟨hrM, hrSub, hrFn, hrCnt⟩
  exact ⟨r, hrP,
    (addOmega2Poset_le_iff hκM).mpr ⟨hrP, hp₁, fun z hz => ZFSet.mem_union.mpr (Or.inl hz)⟩,
    (addOmega2Poset_le_iff hκM).mpr ⟨hrP, hp₂, fun z hz => ZFSet.mem_union.mpr (Or.inr hz)⟩⟩


private theorem b2_addOmega2_dense_split_pair {κ ξ₁ ξ₂ : ZFSet.{u}}
    (hκM : κ ∈ M) (hξ₁ : ξ₁ ∈ κ) (hξ₂ : ξ₂ ∈ κ) (hne : ξ₁ ≠ ξ₂) :
    let D := ZFSet.sep (fun p => ∃ α ∈ aleph2In M,
      ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ p ∧
      ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ p) (addOmega2Poset M κ hκM).P
    D ∈ M ∧ (addOmega2Poset M κ hκM).IsDense D := by
  let poset := addOmega2Poset M κ hκM
  have hTransM := TransitiveModel.trans (M := M)
  have hWM : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M' : aleph2In M ∈ M := aleph2In_mem
  have h0M : zfNat.{u} 0 ∈ M := hTransM hWM (zfNat_mem_omega 0)
  have h1NumM : zfNat.{u} 1 ∈ M := hTransM hWM (zfNat_mem_omega 1)
  have h2NumM : zfNat.{u} 2 ∈ M := hTransM hWM (zfNat_mem_omega 2)
  let D := ZFSet.sep (fun p => ∃ α ∈ aleph2In M,
    ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ p ∧
    ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ p) poset.P
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1,
          (∃ z ∈ ρ 0, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 4) ∧ u = ZFSet.pair (ρ 2) α) ∧
          (∃ z ∈ ρ 0, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 5) ∧ u = ZFSet.pair (ρ 3) α)) :=
      PureDelta0.bex 1
        ((PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 8 2).and (PureDelta0.isPair 6 3 0))))).and
         (PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 9 2).and (PureDelta0.isPair 7 3 0))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph2In M, ξ₁, ξ₂, zfNat.{u} 1, zfNat.{u} 0] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M'
        · exact hTransM hκM hξ₁
        · exact hTransM hκM hξ₂
        · exact h1NumM
        · exact h0M)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) poset.P_mem
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun α => and_congr_right fun _ => and_congr ?_ ?_
    · exact ⟨by rintro ⟨z, hz, _, _, u, _, rfl, rfl⟩; exact hz, fun hz =>
        ⟨_, hz, {ZFSet.pair ξ₁ α}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ₁ α,
          ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩⟩
    · exact ⟨by rintro ⟨z, hz, _, _, u, _, rfl, rfl⟩; exact hz, fun hz =>
        ⟨_, hz, {ZFSet.pair ξ₂ α}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ₂ α,
          ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩⟩
  refine ⟨hDM, fun p hpP => ?_⟩
  obtain ⟨hpM, hpSub, hpFn, hpDomCnt⟩ := (mem_addOmega2Poset_P hκM).mp hpP
  let used := ZFSet.sep (fun α => ZFSet.pair ξ₁ α ∈ dom p ∨ ZFSet.pair ξ₂ α ∈ dom p) (aleph2In M)
  have hUsedM : used ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ z ∈ ρ 1, ∃ b ∈ ρ 4, z = ZFSet.pair (ZFSet.pair (ρ 2) (ρ 0)) b) ∨
        (∃ z ∈ ρ 1, ∃ b ∈ ρ 4, z = ZFSet.pair (ZFSet.pair (ρ 3) (ρ 0)) b)) :=
      have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
        (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
          (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
      (PureDelta0.bex 1 (PureDelta0.bex 5 (hPP 4 2 0 1))).or
        (PureDelta0.bex 1 (PureDelta0.bex 5 (hPP 5 2 0 1)))
    have hD1 := hRaw.toDefinable1 (M := M) [p, ξ₁, ξ₂, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hpM
      · exact hTransM hκM hξ₁
      · exact hTransM hκM hξ₂
      · exact h2NumM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) h1M'
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      mem_dom]
    refine or_congr ⟨fun ⟨z, hzp, b, _, hEq⟩ => ⟨b, hEq ▸ hzp⟩,
        fun ⟨b, hb⟩ => ⟨_, hb, b, (ZFSet.pair_mem_prod.mp (hpSub hb)).2, rfl⟩⟩
      ⟨fun ⟨z, hzp, b, _, hEq⟩ => ⟨b, hEq ▸ hzp⟩,
        fun ⟨b, hb⟩ => ⟨_, hb, b, (ZFSet.pair_mem_prod.mp (hpSub hb)).2, rfl⟩⟩
  have hUsedCnt : SmallIn M used := by
    let domP0 := ZFSet.sep (fun x => ∃ α ∈ used, x = ZFSet.pair ξ₁ α ∨ x = ZFSet.pair ξ₂ α)
      (dom p)
    have hDP0M : domP0 ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ρ 0 = ZFSet.pair (ρ 2) α ∨ ρ 0 = ZFSet.pair (ρ 3) α) :=
        PureDelta0.bex 1 ((PureDelta0.isPair 3 0 1).or (PureDelta0.isPair 4 0 1))
      have hD1 := hRaw.toDefinable1 (M := M) [used, ξ₁, ξ₂] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hUsedM
        · exact hTransM hκM hξ₁
        · exact hTransM hκM hξ₂)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (dom_mem hpM)
    let surj' := ZFSet.sep (fun pr => ∃ x ∈ domP0, ∃ α ∈ used, pr = ZFSet.pair x α ∧
      (x = ZFSet.pair ξ₁ α ∨ x = ZFSet.pair ξ₂ α)) (ZFSet.prod domP0 used)
    have hSurj'M : surj' ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair x α ∧
            (x = ZFSet.pair (ρ 3) α ∨ x = ZFSet.pair (ρ 4) α)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.isPair 5 0 1).or (PureDelta0.isPair 6 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M) [domP0, used, ξ₁, ξ₂] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hDP0M
        · exact hUsedM
        · exact hTransM hκM hξ₁
        · exact hTransM hκM hξ₂)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hDP0M hUsedM)
    refine smallIn_of_hasSurjectionIn hUsedM hDP0M
      ⟨surj', hSurj'M, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun α hα => ?_⟩
      (smallIn_of_subset hDP0M (dom_mem hpM) ZFSet.sep_subset hpDomCnt)
    · obtain ⟨_, α, hαU, hEq⟩ := ZFSet.mem_sep.mp hx
      refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hαU⟩,
        x, hx, α, hαU, rfl, hEq⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, _, _, hP, hEq'⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      rcases hEq with rfl | rfl <;> rcases hEq' with h | h
      · exact (ZFSet.pair_inj.mp h).2.symm
      · exact (hne (ZFSet.pair_inj.mp h).1).elim
      · exact (hne (ZFSet.pair_inj.mp h).1.symm).elim
      · exact (ZFSet.pair_inj.mp h).2.symm
    · obtain ⟨_, h1 | h2⟩ := ZFSet.mem_sep.mp hα
      · have hx : ZFSet.pair ξ₁ α ∈ domP0 := ZFSet.mem_sep.mpr ⟨h1, α, hα, Or.inl rfl⟩
        exact ⟨_, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hα⟩,
          _, hx, α, hα, rfl, Or.inl rfl⟩⟩
      · have hx : ZFSet.pair ξ₂ α ∈ domP0 := ZFSet.mem_sep.mpr ⟨h2, α, hα, Or.inr rfl⟩
        exact ⟨_, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hα⟩,
          _, hx, α, hα, rfl, Or.inr rfl⟩⟩
  obtain ⟨α, hα1, hαFresh⟩ : ∃ α ∈ aleph2In M, α ∉ used := by
    by_contra hAll; push Not at hAll
    exact not_hasInjectionIn_aleph2In_aleph1In (smallIn_of_subset h1M' hUsedM hAll hUsedCnt)
  have hαM := hTransM h1M' hα1
  have hNot1 : ZFSet.pair ξ₁ α ∉ dom p := fun h => hαFresh (ZFSet.mem_sep.mpr ⟨hα1, Or.inl h⟩)
  have hNot2 : ZFSet.pair ξ₂ α ∉ dom p := fun h => hαFresh (ZFSet.mem_sep.mpr ⟨hα1, Or.inr h⟩)
  let e1 := ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1)
  let e2 := ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0)
  let q := insert e1 (insert e2 p)
  have he1M : e1 ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.pair_mem (hTransM hκM hξ₁) hαM) h1NumM
  have he2M : e2 ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.pair_mem (hTransM hκM hξ₂) hαM) h0M
  have hqM : q ∈ M := TransitiveModel.insert_mem he1M (TransitiveModel.insert_mem he2M hpM)
  have hqSub : q ⊆ ZFSet.prod (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2) := by
    intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₁, hα1⟩,
        zfNat_mem_iff.mpr (by omega)⟩
    · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzp
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₂, hα1⟩,
          zfNat_mem_iff.mpr (by omega)⟩
      · exact hpSub hzp
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => by
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
        · exact ⟨_, _, rfl⟩
        · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzp
          · exact ⟨_, _, rfl⟩
          · exact hpFn.1 z hzp,
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
      rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
    · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
      · exact (hne (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h2).1).1).elim
      · exact (hNot1 (mem_dom.mpr ⟨y₂, h2⟩)).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1
      · exact (hne (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h1).1).1).elim
      · exact (hNot1 (mem_dom.mpr ⟨y₁, h1⟩)).elim
    · rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
      · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; exact (hNot2 (mem_dom.mpr ⟨y₂, h2⟩)).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2; exact (hNot2 (mem_dom.mpr ⟨y₁, h1⟩)).elim
      · exact hpFn.2 x y₁ y₂ h1 h2
  have hDomqEq : dom q = insert (ZFSet.pair ξ₁ α) (insert (ZFSet.pair ξ₂ α) (dom p)) := by
    ext x; simp only [mem_dom, q, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨y, h | h | h⟩
      · exact Or.inl (ZFSet.pair_inj.mp h).1
      · exact Or.inr (Or.inl (ZFSet.pair_inj.mp h).1)
      · exact Or.inr (Or.inr ⟨y, h⟩)
    · rintro (rfl | rfl | ⟨y, hy⟩)
      · exact ⟨zfNat 1, Or.inl rfl⟩
      · exact ⟨zfNat 0, Or.inr (Or.inl rfl)⟩
      · exact ⟨y, Or.inr (Or.inr hy)⟩
  have hqDomCnt : SmallIn M (dom q) := by
    rw [hDomqEq]
    exact smallIn_insert (TransitiveModel.pair_mem (hTransM hκM hξ₁) hαM)
      (TransitiveModel.insert_mem (TransitiveModel.pair_mem (hTransM hκM hξ₂) hαM) (dom_mem hpM))
      (smallIn_insert (TransitiveModel.pair_mem (hTransM hκM hξ₂) hαM) (dom_mem hpM)
        hpDomCnt)
  have hqP : q ∈ poset.P := (mem_addOmega2Poset_P hκM).mpr ⟨hqM, hqSub, hqFn, hqDomCnt⟩
  exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, α, hα1, ZFSet.mem_insert _ _,
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)⟩,
    (addOmega2Poset_le_iff hκM).mpr ⟨hqP, hpP, fun z hz =>
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz)⟩⟩

/-- **Adding `κ` Subsets of `ω₂`**: forcing over `M : CTM` with `Add(ω₂, κ)` produces an injection
`κ ↪ 𝒫^{M[G]}(ω₂^{M[G]})` in `M[G]`. -/
theorem addOmega2Poset_adds_kappa_subsets (M : CTM.{u}) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier κ hκM) G)
    (h1Eq : aleph2In (M.extend (addOmega2Poset M.carrier κ hκM) hG).carrier =
      aleph2In M.carrier) :
    let MG := (M.extend (addOmega2Poset M.carrier κ hκM) hG).carrier
    HasInjectionIn MG κ (TransitiveModel.powersetIn MG (aleph2In MG)) := by
  let poset := addOmega2Poset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem hκM
  have hGSetMG : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  have hMemGSet : ∀ p, p ∈ genericSet poset G ↔ p ∈ G := fun p => mem_genericSet hG.subset
  -- `U = ⋃ G ∈ MG` is a partial function `(κ × ω₂^M) ⇀ 2`.
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have h1MG : aleph2In MG ∈ MG := aleph2In_mem
  have h1M : aleph2In M.carrier ∈ MG := h1Eq ▸ h1MG
  have hOneMG : zfNat.{u} 1 ∈ MG := hTransMG hW (zfNat_mem_omega 1)
  have hU_MG : ZFSet.sUnion (genericSet poset G) ∈ MG := TransitiveModel.sUnion_mem hGSetMG
  let U := ZFSet.sUnion (genericSet poset G)
  have hP1MG := TransitiveModel.powersetIn_mem (M := MG) h1MG
  -- Define `Φ : κ → 𝒫^{MG}(ω₂^{MG})` sending `ξ ↦ { α ∈ ω₂^{MG} | pair (pair ξ α) 1 ∈ U }`.
  let Φ := ZFSet.sep (fun pr => ∃ ξ ∈ κ, ∃ S ∈ TransitiveModel.powersetIn MG (aleph2In MG),
    pr = ZFSet.pair ξ S ∧ ∀ α ∈ aleph2In MG,
      α ∈ S ↔ ZFSet.pair (ZFSet.pair ξ α) (zfNat.{u} 1) ∈ U)
    (ZFSet.prod κ (TransitiveModel.powersetIn MG (aleph2In MG)))
  have hΦM : Φ ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=κ, 2=𝒫(ω₂), 3=ω₂, 4=1, 5=U`
        ∃ ξ ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair ξ S ∧ ∀ α ∈ ρ 3,
          α ∈ S ↔ ∃ z ∈ ρ 5, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 4) ∧ u = ZFSet.pair ξ α) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff
          (PureDelta0.bex 8 (PureDelta0.bex 0 (PureDelta0.bex 0
            ((PureDelta0.isPair 0 10 2).and (PureDelta0.isPair 5 3 0)))))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [κ, TransitiveModel.powersetIn MG (aleph2In MG), aleph2In MG, zfNat.{u} 1, U] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hκMG hP1MG)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun S =>
      and_congr_right fun _ => and_congr_right fun _ => forall_congr' fun α =>
      imp_congr_right fun _ => iff_congr Iff.rfl ⟨?_, ?_⟩
    · rintro ⟨z, hzU, _, _, u, _, rfl, rfl⟩; exact hzU
    · intro hzU
      exact ⟨ZFSet.pair (ZFSet.pair ξ α) (zfNat 1), hzU, {ZFSet.pair ξ α},
        ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ α, ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩
  -- `U` is a function (since `G` is directed!).
  have hUFn : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ U → ZFSet.pair x y₂ ∈ U → y₁ = y₂ := by
    intro x y₁ y₂ h1 h2
    obtain ⟨p₁, hp₁, hx1⟩ := ZFSet.mem_sUnion.mp h1
    obtain ⟨p₂, hp₂, hx2⟩ := ZFSet.mem_sUnion.mp h2
    obtain ⟨r, hrG, hrp₁, hrp₂⟩ := hG.directed ((hMemGSet p₁).mp hp₁) ((hMemGSet p₂).mp hp₂)
    have : TransitiveModel M.carrier := M.model
    have hrFn := ((mem_addOmega2Poset_P hκM).mp (hG.subset hrG)).2.2.1
    exact hrFn.2 x y₁ y₂ (((addOmega2Poset_le_iff hκM).mp hrp₁).2.2 hx1)
      (((addOmega2Poset_le_iff hκM).mp hrp₂).2.2 hx2)
  refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun ξ hξκ => ?_⟩, fun ξ₁ hξ₁ ξ₂ hξ₂ S _ h1 h2 => ?_⟩
  · let Aξ := ZFSet.sep (fun α => ZFSet.pair (ZFSet.pair ξ α) (zfNat.{u} 1) ∈ U) (aleph2In MG)
    have hAξM : Aξ ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ z ∈ ρ 1, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 2) ∧ u = ZFSet.pair (ρ 3) (ρ 0)) :=
        PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 5 2).and (PureDelta0.isPair 6 3 0))))
      have hD1 := hRaw.toDefinable1 (M := MG) [U, zfNat.{u} 1, ξ] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hU_MG
        · exact hOneMG
        · exact hTransMG hκMG hξκ)
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) h1MG
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine ⟨?_, fun hz =>
        ⟨ZFSet.pair (ZFSet.pair ξ (ρ 0)) (zfNat 1), hz, {ZFSet.pair ξ (ρ 0)},
          ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ (ρ 0),
          ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩⟩
      rintro ⟨z, hz, _, _, u, _, rfl, rfl⟩; exact hz
    have hAξP : Aξ ∈ TransitiveModel.powersetIn MG (aleph2In MG) :=
      (TransitiveModel.mem_powersetIn h1MG).mpr ⟨hAξM, ZFSet.sep_subset⟩
    refine ⟨Aξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hAξP⟩, ξ, hξκ, Aξ, hAξP, rfl,
      fun α hα => by simp [Aξ, hα]⟩, fun S' hS' => ?_⟩
    obtain ⟨_, _, _, _, hS'P, hEq, hIff'⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hS'Sub := ((TransitiveModel.mem_powersetIn h1MG).mp hS'P).2
    ext α; rw [ZFSet.mem_sep]
    exact ⟨fun hα => ⟨hS'Sub hα, (hIff' α (hS'Sub hα)).mp hα⟩,
      fun ⟨hα1, hIn⟩ => (hIff' α hα1).mpr hIn⟩
  · -- Injectivity: for `ξ₁ ≠ ξ₂`, density gives `α ∈ ω₂^M` with
    -- `((ξ₁, α), 1) ∈ U` and `((ξ₂, α), 0) ∈ U`.
    by_contra hne
    obtain ⟨_, _, _, _, _, hE1, hIff1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨_, _, _, _, _, hE2, hIff2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    have hWitness : ∃ p ∈ G, ∃ α ∈ aleph2In M.carrier,
        ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ p ∧
        ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ p := by
      obtain ⟨hDM, hDDense⟩ := b2_addOmega2_dense_split_pair (M := M.carrier) hκM hξ₁ hξ₂ hne
      obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDDense
      exact ⟨p, hpG, (ZFSet.mem_sep.mp hpD).2⟩
    obtain ⟨p, hpG, α, hα1, h1p, h2p⟩ := hWitness
    have hα1MG : α ∈ aleph2In MG := h1Eq.symm ▸ hα1
    have h1U : ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ U :=
      ZFSet.mem_sUnion.mpr ⟨p, (hMemGSet p).mpr hpG, h1p⟩
    have h2U : ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ U :=
      ZFSet.mem_sUnion.mpr ⟨p, (hMemGSet p).mpr hpG, h2p⟩
    have hαS : α ∈ S := (hIff1 α hα1MG).mpr h1U
    have h2U1 : ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 1) ∈ U := (hIff2 α hα1MG).mp hαS
    have h10 : zfNat.{u} 1 = zfNat.{u} 0 := hUFn _ _ _ h2U1 h2U
    exact Nat.one_ne_zero (zfNat_injective h10)

assert_standard_axioms addOmega2Poset_adds_kappa_subsets

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularBridgeLevels
section _Consolidated_002

/-!
# Prefix listings and the colors of first splits

The internal listing strictly below a level also bounds the number of
prefixes through any earlier level. Conversely the actual prefixes through a
level already provide all the required codes below it. For colors one can
use any finite bound on the internally admitted thresholds. Going back,
admit precisely the thresholds at most the chosen color.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Function TopologyByExample.Cardinals
open TopologyByExample.Cardinals.SingularTests (I Branch)

namespace TopologyByExample.Forcing.Singular.Bridge

variable {B : Set Branch} {R C : ZFSet.{0}}

/-- The actual prefixes through a fixed level. -/
abbrev Prefix (B : Set Branch) (i : I) :=
  Set.range (fun b : B ↦ fun j : Set.Iic i ↦ b.val j.val)

theorem Rows.prefixes (r : Rows B R) (h : SmallLevels Set.univ A H R) (i : I) :
    #(Prefix B i) ≤ aleph 1 := by
  obtain ⟨t, ht⟩ := level_above i
  obtain ⟨P, _, hp, hs⟩ := h _ (level t).property
  have hcard : P.card ≤ aleph 1 :=
    (hasInjectionIn_univ_iff.mp hp).trans_eq card_aleph1In_univ
  have code (p : Prefix B i) : ∃ s : P, ∀ j : Set.Iic i,
      (level j.val).val ∈ s.val ↔ p.val j = true := by
    obtain ⟨b, hb⟩ := p.property
    obtain ⟨s, hsP, he⟩ := hs _ (r.index b).property
    refine ⟨⟨s, hsP⟩, fun j ↦ ?_⟩
    have hj : j.val < t := j.property.trans_lt ht
    rw [← hb]
    exact (he _ (level_mem.mpr hj)).trans (r.bit b j.val)
  choose g hg using code
  have hi : Injective g := by
    intro p q he
    refine Subtype.ext (funext fun j ↦ Bool.eq_iff_iff.mpr ?_)
    rw [← hg p j, ← hg q j, he]
  exact (mk_le_card hi).trans hcard

theorem Rows.smallLevels (r : Rows B R) (h : ∀ i, #(Prefix B i) ≤ aleph 1) :
    SmallLevels Set.univ A H R := by
  intro t ht
  obtain ⟨i, rfl⟩ := exists_level ht
  let g (p : Prefix B i) := ZFSet.range
    (fun j : {j : Set.Iic i // p.val j = true} ↦ (level j.val.val).val)
  refine ⟨ZFSet.range g, Set.mem_univ _, hasInjectionIn_univ_iff.mpr
    (((card_range_le g).trans (h i)).trans_eq card_aleph1In_univ.symm), fun a ha ↦ ?_⟩
  obtain ⟨b, hb⟩ := r.index.surjective ⟨a, ha⟩
  let p : Prefix B i := ⟨_, Set.mem_range_self b⟩
  refine ⟨g p, ZFSet.mem_range.mpr ⟨p, rfl⟩, fun j hj ↦ ?_⟩
  obtain ⟨k, rfl⟩ := exists_level (isOrdinal_aleph1In.isTransitive.mem_trans hj
    (level i).property)
  have he : (r.index b).val = a := congrArg Subtype.val hb
  dsimp only [g]
  rw [← he, r.bit, ZFSet.mem_range]
  constructor
  · rintro ⟨l, hl⟩
    rw [← level_injective hl]
    exact l.property
  · exact fun hk ↦ ⟨⟨⟨k, (level_mem.mp hj).le⟩, hk⟩, rfl⟩

theorem of_boundedColors (h : BoundedColors H C) :
    ∃ c : I → ℕ, ∀ i n, ZFSet.pair (level i).val (zfNat n) ∈ C → n ≤ c i := by
  have hb (i : I) : ∃ m : ℕ, ∀ n, ZFSet.pair (level i).val (zfNat n) ∈ C → n ≤ m := by
    obtain ⟨m, hm, hs⟩ := h _ (level i).property
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨k, fun n hn ↦ (zfNat_mem_iff.mp (hs _ (zfNat_mem_omega n) hn)).le⟩
  exact Classical.skolem.mp hb

theorem to_boundedColors (c : I → ℕ) :
    ∃ C : ZFSet.{0}, BoundedColors H C ∧
      ∀ i n, n ≤ c i → ZFSet.pair (level i).val (zfNat n) ∈ C := by
  let D := {p : I × ℕ // p.2 ≤ c p.1}
  let g (p : D) := ZFSet.pair (level p.val.1).val (zfNat p.val.2)
  refine ⟨ZFSet.range g, ?_, fun i n h ↦ ZFSet.mem_range.mpr ⟨⟨(i, n), h⟩, rfl⟩⟩
  intro t ht
  obtain ⟨i, rfl⟩ := exists_level ht
  refine ⟨zfNat (c i + 1), zfNat_mem_omega _, fun n _ hn ↦ ?_⟩
  obtain ⟨p, hp⟩ := ZFSet.mem_range.mp hn
  obtain ⟨hi, he⟩ := ZFSet.pair_inj.mp hp
  rw [← he, ← level_injective hi]
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le p.property)

theorem Rows.of_high (r : Rows B R) {c : I → ℕ}
    (hc : ∀ i n, ZFSet.pair (level i).val (zfNat n) ∈ C → n ≤ c i)
    {n : ℕ} {x y : B} (h : High H R C (zfNat n) (r.index x).val (r.index y).val) :
    SingularTests.High c n x.val y.val := by
  intro i he hd
  refine hc i n (h _ (level i).property (fun j hj ↦ ?_) (fun h ↦ hd ((r.same_bit x y i).mp h)))
  obtain ⟨k, rfl⟩ := exists_level (isOrdinal_aleph1In.isTransitive.mem_trans hj
    (level i).property)
  exact (r.same_bit x y k).mpr (he k (level_mem.mp hj))

theorem Rows.to_high (r : Rows B R) {c : I → ℕ}
    (hc : ∀ i n, n ≤ c i → ZFSet.pair (level i).val (zfNat n) ∈ C)
    {n : ℕ} {x y : B} (h : SingularTests.High c n x.val y.val) :
    High H R C (zfNat n) (r.index x).val (r.index y).val := by
  intro t ht he hd
  obtain ⟨i, rfl⟩ := exists_level ht
  exact hc i n (h i (fun j hj ↦ (r.same_bit x y j).mp (he _ (level_mem.mpr hj)))
    (fun h ↦ hd ((r.same_bit x y i).mpr h)))

assert_standard_axioms Rows.prefixes
assert_standard_axioms Rows.smallLevels

end TopologyByExample.Forcing.Singular.Bridge

end
end _Consolidated_002

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularWith
section _Consolidated_003

/-!
# A strengthened splitting property for the first forcing extension

A finite tuple can carry several conditions of an auxiliary forcing.
If tuples with compatible labels never match unless equal, their projection
has size at most ℵ₁. This property descends to ordinary richness after
forcing with the auxiliary order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

/-- No distinct matching tuples with compatible labels. -/
def Bad (H R C P L N n S : ZFSet.{u}) : Prop :=
  ∀ x, ∀ q ∈ P, ZFSet.pair x q ∈ S →
  ∀ y, ∀ r ∈ P, ZFSet.pair y r ∈ S →
    (∃ t ∈ P, ZFSet.pair t q ∈ L ∧ ZFSet.pair t r ∈ L) →
    Match H R C N n x y → x = y

/-- Richness with auxiliary forcing labels. -/
def RichWith (M : Set ZFSet.{u}) [TransitiveModel M] (A H R C P L : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ N ∈ ZFSet.omega, ∀ S ∈ M,
    S ⊆ ZFSet.prod (TransitiveModel.funsIn M n A) P →
    Bad H R C P L N n S → HasInjectionIn M (dom S) H

end TopologyByExample.Forcing.Singular

end
end _Consolidated_003

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Chain
section _Consolidated_004

/-!
# Countable closure of the poset of initial segments, and the `ω₁`-chain builder

* the function of tops of a chain `c : ζ → P` lies in `M`;
* `sqPoset M` is `σ`-closed;
* the chain builder `exists_omega1_chain` (to be added).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Chain

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `y` is the top of the function `v` with successor-ordinal domain, expressed by `∈`-bounded
quantifiers over `M`. -/
def TopRel (M : Set ZFSet.{u}) (v y : ZFSet.{u}) : Prop :=
  y ∈ dom v ∧ ∀ z ∈ M, z ∈ dom v → z ∈ y ∨ z = y

theorem topRel_iff {v y : ZFSet.{u}} (hv : IsSqCond M v) : TopRel M v y ↔ y = sqTop v := by
  constructor
  · rintro ⟨hy, hall⟩
    have hsM : sqTop v ∈ M := TransitiveModel.trans aleph2In_mem hv.top_mem
    rcases hv.mem_dom_iff.mp hy with h | h
    · exact h
    · rcases hall (sqTop v) hsM (hv.mem_dom_iff.mpr (Or.inl rfl)) with h' | h'
      · exact (ZFSet.mem_asymm h h').elim
      · exact h'.symm
  · rintro rfl
    refine ⟨hv.mem_dom_iff.mpr (Or.inl rfl), fun z _ hz => ?_⟩
    rcases hv.mem_dom_iff.mp hz with h | h
    · exact Or.inr h
    · exact Or.inl h

theorem definablePred_topRel (i j : ℕ) :
    DefinablePred M (fun ρ => TopRel M (ρ i) (ρ j)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0 : DefinablePred M (fun ρ => TopRel M (ρ 0) (ρ 1)) :=
    ((Delta0Pred.mem_dom hT hNe 1 0).toDefinable.and
      (DefinablePred.all (((Delta0Pred.mem_dom hT hNe 0 1).toDefinable).imp
        (((Delta0Pred.mem hNe 0 2).or (Delta0Pred.eq hNe 0 2)).toDefinable))
        )).of_iff fun _ _ => by
      simp only [TopRel, envCons_zero, envCons_succ]
  exact (h0.reindex (fun | 0 => i | 1 => j | n => n)).of_iff fun _ _ => Iff.rfl

/-- The function of tops of a chain of conditions lies in `M`. -/
theorem exists_top_function {ζ c : ZFSet.{u}} (hζ : ζ ∈ aleph2In M) (hcM : c ∈ M)
    (hc : ZFSet.IsFunc ζ (sqCondSet M) c) :
    ∃ t ∈ M, ZFSet.IsFunc ζ (aleph2In M) t ∧ ∀ η ∈ ζ, apply t η = sqTop (apply c η) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hζM : ζ ∈ M := hT aleph2In_mem hζ
  have hΦ : Definable1 M (fun w => ∃ x ∈ ζ, ∃ y ∈ aleph2In M, ∃ v ∈ ran c,
      w = ZFSet.pair x y ∧ ZFSet.pair x v ∈ c ∧ TopRel M v y) :=
    (DefinablePred.bex_const hT hζM (DefinablePred.bex_const hT aleph2In_mem
      (DefinablePred.bex_const hT (ran_mem hcM)
        ((Delta0Pred.isPair hT hNe 2 1 3).toDefinable.and
          ((Delta0Pred.pair_mem_const hT hNe hcM 2 0).toDefinable.and
            (definablePred_topRel 0 1)))))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  let t := ZFSet.sep (fun w => ∃ x ∈ ζ, ∃ y ∈ aleph2In M, ∃ v ∈ ran c,
      w = ZFSet.pair x y ∧ ZFSet.pair x v ∈ c ∧ TopRel M v y)
    (ZFSet.prod ζ (aleph2In M))
  have htM : t ∈ M := TransitiveModel.sep_mem_of_definable hΦ
    (TransitiveModel.prod_mem hζM aleph2In_mem)
  have hcF := isFunction_of_isFunc hc
  have hcond : ∀ η ∈ ζ, IsSqCond M (apply c η) := fun η hη =>
    (mem_sqCondSet_iff.mp (apply_mem_codomain hc hη)).2
  have hmem : ∀ η ∈ ζ, ZFSet.pair η (sqTop (apply c η)) ∈ t := by
    intro η hη
    have hcη := hcond η hη
    have hpc : ZFSet.pair η (apply c η) ∈ c := pair_apply_mem hcF
      (by rw [dom_eq_of_isFunc hc]; exact hη)
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hcη.top_mem⟩, η, hη,
      sqTop (apply c η), hcη.top_mem, apply c η, mem_ran.mpr ⟨η, hpc⟩, rfl, hpc,
      (topRel_iff hcη).mpr rfl⟩
  have hpair : ∀ η y, ZFSet.pair η y ∈ t → η ∈ ζ ∧ y = sqTop (apply c η) := by
    intro η y h
    obtain ⟨_, x, hx, y', hy', v, hv, hw, hxv, hrel⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hw
    have hvv : v = apply c η := (apply_eq_of_mem hcF hxv).symm
    subst hvv
    exact ⟨hx, (topRel_iff (hcond _ hx)).mp hrel⟩
  refine ⟨t, htM, ⟨fun z hz => (ZFSet.mem_sep.mp hz).1, fun η hη => ?_⟩, fun η hη => ?_⟩
  · refine ⟨sqTop (apply c η), hmem η hη, fun y hy => ?_⟩
    exact (hpair η y hy).2
  · exact apply_eq_of_mem (isFunction_of_isFunc ⟨fun z hz => (ZFSet.mem_sep.mp hz).1,
      fun η hη => ⟨sqTop (apply c η), hmem η hη, fun y hy => (hpair η y hy).2⟩⟩) (hmem η hη)

/-- The set of values of a function on a countable subset of its domain is countable. -/
theorem isCountableIn_tImg {ζ B t η : ZFSet.{u}} (htM : t ∈ M) (ht : ZFSet.IsFunc ζ B t)
    (hBM : B ∈ M) (hηM : η ∈ M) (hηζ : η ⊆ ζ) (hc : IsCountableIn M η) :
    IsCountableIn M (tImg t η) := by
  obtain ⟨W, hWM, _, hWc, hW⟩ := exists_isCountableIn_image htM ht hBM hηM hηζ hc
  refine isCountableIn_of_subset (tImg_mem htM hηM) hWM (fun y hy => ?_) hWc
  obtain ⟨x, hx, h⟩ := mem_tImg.mp hy
  exact hW x hx y h

theorem le_sqPoset_iff' {p q : ZFSet.{u}} :
    (sqPoset M).Le q p ↔ q ∈ M ∧ IsSqCond M q ∧ p ∈ M ∧ IsSqCond M p ∧ p ⊆ q := by
  rw [le_sqPoset_iff, mem_sqCondSet_iff, mem_sqCondSet_iff]
  tauto

/-- Two conditions with the same top, one extending the other, are equal. -/
theorem IsSqCond.eq_of_subset_of_top_eq {p q : ZFSet.{u}} (hp : IsSqCond M p) (hq : IsSqCond M q)
    (hpq : p ⊆ q) (ht : sqTop p = sqTop q) : p = q := by
  refine ZFSet.ext fun z => ⟨fun hz => hpq hz, fun hz => ?_⟩
  obtain ⟨a, b, rfl⟩ := hq.1.1 z hz
  have ha : a ∈ dom p := by
    rw [hp.dom_eq, ht, ← hq.dom_eq]
    exact mem_dom.mpr ⟨b, hz⟩
  have h1 := hpq (pair_apply_mem hp.1 ha)
  have h2 : apply p a = b := hq.1.2 a (apply p a) b h1 hz
  exact h2 ▸ pair_apply_mem hp.1 ha

/-- The poset of initial segments is `σ`-closed. -/
theorem sqPoset_isSigmaClosed : IsSigmaClosed M (sqPoset M) := by
  intro s hsM hs hstep
  have hcond : ∀ n : ℕ, IsSqCond M (apply s (zfNat n)) := fun n =>
    (mem_sqCondSet_iff.mp (apply_mem_codomain hs (zfNat_mem_omega n))).2
  have hsub1 : ∀ n : ℕ, apply s (zfNat n) ⊆ apply s (zfNat (n + 1)) := fun n =>
    (le_sqPoset_iff'.mp (hstep n)).2.2.2.2
  have hnat : ∀ n m : ℕ, n ≤ m → apply s (zfNat n) ⊆ apply s (zfNat m) := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact fun _ h => h
    | succ m _ ih => exact fun z hz => hsub1 m (ih hz)
  by_cases hlargest : ∃ n : ℕ, ∀ m : ℕ, sqTop (apply s (zfNat m)) ⊆ sqTop (apply s (zfNat n))
  · obtain ⟨n, hn⟩ := hlargest
    refine ⟨apply s (zfNat n), mem_sqCondSet_iff.mpr
      ⟨apply_mem hsM (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n)),
        hcond n⟩, fun m => ?_⟩
    rw [le_sqPoset_iff']
    refine ⟨apply_mem hsM (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n)),
      hcond n, apply_mem hsM (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega m)),
      hcond m, ?_⟩
    rcases le_total m n with h | h
    · exact hnat m n h
    · have heq : apply s (zfNat n) = apply s (zfNat m) :=
        (hcond n).eq_of_subset_of_top_eq (hcond m) (hnat n m h)
          (ZFSet.ext fun _ => ⟨fun hx =>
            (hcond n).top_subset_of_subset (hcond m) (hnat n m h) hx, fun hx => hn m hx⟩)
      rw [heq]
  · push Not at hlargest
    have hωM : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hωζ : ZFSet.omega.{u} ∈ aleph2In M :=
      (isOrdinal_aleph2In (M := M)).isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In
    obtain ⟨t, htM, ht, hte⟩ := exists_top_function hωζ hsM hs
    have hdesc : ∀ η ∈ ZFSet.omega.{u}, ∀ η' ∈ ZFSet.omega.{u}, η ⊆ η' →
        apply s η ⊆ apply s η' := by
      intro η hη η' hη' h
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hη
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hη'
      exact hnat n m (zfNat_subset_iff.mp h)
    have D : BoundData M ZFSet.omega s t :=
      { zeta_mem := hωζ
        zeta_limit := isLimitOrdinal_omega
        c_mem := hsM
        t_mem := htM
        c_func := hs
        t_func := ht
        t_eq := hte
        desc := hdesc
        h1 := by
          intro η hη
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hη
          obtain ⟨m, hm⟩ := hlargest n
          refine ⟨zfNat m, zfNat_mem_omega m, ?_⟩
          rw [hte _ hη, hte _ (zfNat_mem_omega m)]
          rcases ZFSet.IsOrdinal.mem_trichotomous (hcond n).isOrdinal_top
            (hcond m).isOrdinal_top with h | h | h
          · exact h
          · exact (hm (fun _ hx => h ▸ hx)).elim
          · exact (hm ((hcond n).isOrdinal_top.subset_of_mem h)).elim
        h2 := by
          intro η hη hl
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hη
          exfalso
          cases n with
          | zero => exact hl.2.1 rfl
          | succ k =>
            have := hl.2.2 (zfNat k) (by
              change zfNat k ∈ insert (zfNat k) (zfNat k)
              exact ZFSet.mem_insert _ _)
            exact ZFSet.mem_irrefl _ this
        h3 := by
          intro η hη
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hη
          have hηM : zfNat n ∈ M := TransitiveModel.trans hωM hη
          refine isCountableIn_tImg htM ht aleph2In_mem hηM
            (isOrdinal_omega.subset_of_mem hη |>.trans fun _ h => h) ?_
          exact isCountableIn_of_subset hηM hωM (isOrdinal_omega.subset_of_mem hη)
            isCountableIn_omega }
    obtain ⟨q, hq, hsubq, _⟩ := D.exists_bound
    refine ⟨q, hq, fun n => ?_⟩
    rw [le_sqPoset_iff]
    exact ⟨hq, mem_sqCondSet_iff.mpr ⟨apply_mem hsM (TransitiveModel.trans hωM
      (zfNat_mem_omega n)), hcond n⟩, hsubq _ (zfNat_mem_omega n)⟩

end Chain

end TopologyByExample.Forcing

end
end _Consolidated_004
