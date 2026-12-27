/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Cohen.Power
public import TopologyByExample.Forcing.Cohen.Size
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Preservation.Closed
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Countable partial functions

The poset of countable partial functions from `κ × ω₁` to `2` is countably closed.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The countably closed forcing poset `Add(ω₁, κ)` of countable partial functions
`κ × ω₁^M ⇀ 2` inside `M`, ordered by reverse inclusion (`p ≤ q ↔ q ⊆ p`) with top element `∅`. -/
def addOmega1Poset (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) (hκM : κ ∈ M) :
    ForcingPoset M where
  P := cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2)
  le := ZFSet.sep (fun pr =>
      ∃ p ∈ cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2),
      ∃ q ∈ cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2),
        pr = ZFSet.pair p q ∧ q ⊆ p)
    (ZFSet.prod (cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2))
      (cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2)))
  one := ∅
  P_mem := cntPartialFunsIn_mem (TransitiveModel.prod_mem hκM aleph1In_mem)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hPM := cntPartialFunsIn_mem (M := M) (TransitiveModel.prod_mem hκM aleph1In_mem)
      (hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2))
    have hP : Definable1 M (fun pr =>
        ∃ p ∈ cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2),
        ∃ q ∈ cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2),
          pr = ZFSet.pair p q ∧ q ⊆ p) :=
      (Delta0Pred.bex_const hTrans hPM (Delta0Pred.bex_const hTrans hPM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := by
    rw [mem_cntPartialFunsIn (TransitiveModel.prod_mem hκM aleph1In_mem)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))]
    refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
    have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
    rw [hdom0]; exact isCountableIn_empty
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
        cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) := by
      rw [mem_cntPartialFunsIn (TransitiveModel.prod_mem hκM aleph1In_mem)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))]
      refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
        ?_⟩
      have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
      rw [hdom0]; exact isCountableIn_empty
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0⟩, p, hp, ∅, h0, rfl,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩

theorem mem_addOmega1Poset_P {κ p : ZFSet.{u}} (hκM : κ ∈ M) :
    p ∈ (addOmega1Poset M κ hκM).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) ∧
        IsFunction p ∧ IsCountableIn M (dom p) :=
  mem_cntPartialFunsIn (TransitiveModel.prod_mem hκM aleph1In_mem)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))

theorem addOmega1Poset_le_iff {κ p q : ZFSet.{u}} (hκM : κ ∈ M) :
    (addOmega1Poset M κ hκM).Le p q ↔
      p ∈ (addOmega1Poset M κ hκM).P ∧ q ∈ (addOmega1Poset M κ hκM).P ∧ q ⊆ p := by
  change ZFSet.pair p q ∈ (addOmega1Poset M κ hκM).le ↔ _
  dsimp only [addOmega1Poset]; rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hq⟩, _, _, _, _, heq, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq; exact ⟨hp, hq, hsub⟩
  · rintro ⟨hp, hq, hsub⟩; exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, hsub⟩

/-- Union of two agreeing conditions in `Add(ω₁, κ)` witnesses compatibility. -/
theorem addOmega1Poset_union_compat {κ p₁ p₂ : ZFSet.{u}} (hκM : κ ∈ M)
    (hp₁ : p₁ ∈ (addOmega1Poset M κ hκM).P) (hp₂ : p₂ ∈ (addOmega1Poset M κ hκM).P)
    (hAgree : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ p₁ → ZFSet.pair x y₂ ∈ p₂ → y₁ = y₂) :
    (addOmega1Poset M κ hκM).Compat p₁ p₂ := by
  obtain ⟨hp₁M, hp₁Sub, hp₁Fn, hp₁Cnt⟩ := (mem_addOmega1Poset_P hκM).mp hp₁
  obtain ⟨hp₂M, hp₂Sub, hp₂Fn, hp₂Cnt⟩ := (mem_addOmega1Poset_P hκM).mp hp₂
  let r := p₁ ∪ p₂
  have hrM : r ∈ M := TransitiveModel.union_mem hp₁M hp₂M
  have hrSub : r ⊆ ZFSet.prod (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) := fun z hz =>
    (ZFSet.mem_union.mp hz).elim (fun h => hp₁Sub h) (fun h => hp₂Sub h)
  have hrFn : IsFunction r := by
    refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (hp₁Fn.1 z) (hp₂Fn.1 z),
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
    · exact hp₁Fn.2 x y₁ y₂ h1 h2
    · exact hAgree x y₁ y₂ h1 h2
    · exact (hAgree x y₂ y₁ h2 h1).symm
    · exact hp₂Fn.2 x y₁ y₂ h1 h2
  have hDomEq : dom r = ZFSet.sUnion {dom p₁, dom p₂} := by
    ext x; simp only [r, mem_dom, ZFSet.mem_union, ZFSet.mem_sUnion, ZFSet.mem_pair]
    constructor
    · rintro ⟨y, h1 | h2⟩
      · exact ⟨dom p₁, Or.inl rfl, mem_dom.mpr ⟨y, h1⟩⟩
      · exact ⟨dom p₂, Or.inr rfl, mem_dom.mpr ⟨y, h2⟩⟩
    · rintro ⟨d, rfl | rfl, hx⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hx; exact ⟨y, Or.inl hy⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hx; exact ⟨y, Or.inr hy⟩
  have hPairM := TransitiveModel.upair_mem (dom_mem hp₁M) (dom_mem hp₂M)
  have hrCnt : IsCountableIn M (dom r) := by
    rw [hDomEq]
    refine isCountableIn_sUnion_of_isCountableIn hPairM
      (isCountableIn_of_isFiniteIn hPairM (isFiniteIn_insert (dom_mem hp₁M)
        (TransitiveModel.singleton_mem (dom_mem hp₂M))
        (isFiniteIn_insert (dom_mem hp₂M) (TransitiveModel.empty_mem M) isFiniteIn_empty)))
      fun d hd => ?_
    rcases ZFSet.mem_pair.mp hd with rfl | rfl <;> assumption
  have hrP : r ∈ (addOmega1Poset M κ hκM).P :=
    (mem_addOmega1Poset_P hκM).mpr ⟨hrM, hrSub, hrFn, hrCnt⟩
  exact ⟨r, hrP,
    (addOmega1Poset_le_iff hκM).mpr ⟨hrP, hp₁, fun z hz => ZFSet.mem_union.mpr (Or.inl hz)⟩,
    (addOmega1Poset_le_iff hκM).mpr ⟨hrP, hp₂, fun z hz => ZFSet.mem_union.mpr (Or.inr hz)⟩⟩

/-- `Add(ω₁, κ)` is countably closed inside `M`. -/
theorem addOmega1Poset_isCountablyClosed {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    IsCountablyClosedIn M (addOmega1Poset M κ hκM) :=
  (isCountablyClosedIn_iff_isSigmaClosed _).mpr ((ClosedBelow.of_partial_functions
    TransitiveModel.omega_mem
    isCardinalIn_omega subset_rfl (mem_addOmega1Poset_P hκM) (addOmega1Poset_le_iff hκM)).sigma
      omega_mem_aleph1In)

end

end

end TopologyByExample.Forcing
