/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.Preservation.PowerSetNames
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals
import Mathlib.Tactic.Lemma

/-!
# A poset of binary trees

The conditions are normal binary trees of size at most `κ` whose height is a successor below `κ⁺`,
and which are closed under limits of small cofinality. They are ordered by end extension.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section HigherSouslinPoset

/-- `γ` is a nonzero limit ordinal. -/
def IsLimitOrd (γ : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal γ ∧ γ ≠ ∅ ∧ ∀ β ∈ γ, zfSucc β ∈ γ

/-- `γ` has cofinality `< κ` inside `M`: some `θ ∈ κ` maps cofinally into `γ`. -/
def HasSmallCofinalityIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ γ : ZFSet.{u}) : Prop :=
  ∃ θ ∈ κ, ∃ f ∈ TransitiveModel.funsIn M θ γ, ∀ β ∈ γ, ∃ ξ ∈ θ, β ∈ apply f ξ

/-- Predicate defining a condition `(α, t)` of `higherSouslinPoset M κ`:
a normal binary tree of height `α + 1 < κ⁺`, size `≤ κ`, closed under cofinal branches of
cofinality `< κ` at every limit level `γ ≤ α`. -/
def IsHigherSouslinCond (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ α t : ZFSet.{u}) : Prop :=
  α ∈ cardSuccIn M κ ∧
  t ∈ M ∧
  t ⊆ binSeqsLtIn M (cardSuccIn M κ) ∧
  (∀ u ∈ t, dom u ⊆ α) ∧
  HasInjectionIn M t κ ∧
  ∅ ∈ t ∧
  (∀ u ∈ t, ∀ β ∈ dom u, restrict u β ∈ t) ∧
  (∀ u ∈ t, dom u ∈ α → extBin u ∅ ∈ t ∧ extBin u {∅} ∈ t) ∧
  (∀ u ∈ t, ∃ v ∈ t, dom v = α ∧ u ⊆ v) ∧
  (∀ γ ∈ cardSuccIn M κ, γ ⊆ α → IsLimitOrd γ → HasSmallCofinalityIn M κ γ →
    ∀ b ∈ binSeqsLtIn M (cardSuccIn M κ), dom b = γ → (∀ β ∈ γ, restrict b β ∈ t) → b ∈ t)

/-- `ρ g = extBin (ρ u) c` is `Δ₀` for a constant `c ∈ M`. -/
lemma delta0Pred_isExtBin_const {M : Set ZFSet.{u}} [TransitiveModel M]
    {c : ZFSet.{u}} (hcM : c ∈ M) (u g : ℕ) :
    Delta0Pred M (fun ρ => ρ g = extBin (ρ u) c) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hSub : Delta0Pred M (fun ρ => ∀ z ∈ ρ u, z ∈ ρ g) :=
    Delta0Pred.ball hT u (Delta0Pred.mem hNe 0 (g + 1))
  have hHasPair : Delta0Pred M (fun ρ =>
      ∃ p ∈ ρ g, ∃ s ∈ p, ∃ d ∈ s, p = ZFSet.pair d c ∧ d = dom (ρ u)) :=
    Delta0Pred.bex hT g (Delta0Pred.bex hT 0 (Delta0Pred.bex hT 0
      ((((Delta0Pred.isPair hT hNe 1 0 3).spec hcM).reindex
        (fun | 0 => 0 | 1 => 2 | n => n)).and
        (Delta0Pred.isDom hT hNe (u + 3) 0))))
  have hEvery : Delta0Pred M (fun ρ =>
      ∀ p ∈ ρ g, p ∈ ρ u ∨ ∃ s ∈ p, ∃ d ∈ s, p = ZFSet.pair d c ∧ d = dom (ρ u)) :=
    Delta0Pred.ball hT g ((Delta0Pred.mem hNe 0 (u + 1)).or
      (Delta0Pred.bex hT 0 (Delta0Pred.bex hT 0
        ((((Delta0Pred.isPair hT hNe 1 0 3).spec hcM).reindex
          (fun | 0 => 0 | 1 => 2 | n => n)).and
          (Delta0Pred.isDom hT hNe (u + 3) 0)))))
  refine (hSub.and (hHasPair.and hEvery)).of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hsu, ⟨p, hpg, _, _, d, _, rfl, rfl⟩, hev⟩
    ext z
    rw [extBin, ZFSet.mem_insert_iff]
    constructor
    · intro hzg
      rcases hev z hzg with hzu | ⟨_, _, d', _, rfl, hd'⟩
      · exact Or.inr hzu
      · exact Or.inl (by rw [hd'])
    · rintro (rfl | hzu)
      · exact hpg
      · exact hsu z hzu
  · intro heq
    rw [heq]
    refine ⟨fun z hz => ZFSet.mem_insert_iff.mpr (Or.inr hz), ?_, fun p hp => ?_⟩
    · exact ⟨ZFSet.pair (dom (ρ u)) c, ZFSet.mem_insert_iff.mpr (Or.inl rfl),
        {dom (ρ u)}, ZFSet.mem_pair.mpr (Or.inl rfl),
        dom (ρ u), ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩
    · rcases ZFSet.mem_insert_iff.mp hp with rfl | hpu
      · exact Or.inr ⟨{dom (ρ u)}, ZFSet.mem_pair.mpr (Or.inl rfl),
          dom (ρ u), ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩
      · exact Or.inl hpu

/-- `extBin (ρ u) c ∈ ρ t` is `Δ₀` for a constant `c ∈ M`. -/
lemma delta0Pred_extBin_mem_const {M : Set ZFSet.{u}} [TransitiveModel M]
    {c : ZFSet.{u}} (hcM : c ∈ M) (u t : ℕ) :
    Delta0Pred M (fun ρ => extBin (ρ u) c ∈ ρ t) :=
  (Delta0Pred.bex (TransitiveModel.trans (M := M)) t
    (delta0Pred_isExtBin_const hcM (u + 1) 0)).of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨g, hgt, hg⟩ => hg ▸ hgt, fun h => ⟨_, h, rfl⟩⟩

/-- `IsLimitOrd (ρ 0)` is `Δ₀`. -/
lemma delta0Pred_isLimitOrd {M : Set ZFSet.{u}} [TransitiveModel M] :
    Delta0Pred M (fun ρ => IsLimitOrd (ρ 0)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hOrd : Delta0Pred M (fun ρ => ZFSet.IsOrdinal (ρ 0)) := Delta0Pred.isOrdinal hT hNe 0
  have hNe0 : Delta0Pred M (fun ρ => ∃ x ∈ ρ 0, x = x) :=
    Delta0Pred.bex hT 0 (Delta0Pred.eq hNe 0 0)
  have hSuccExact : Delta0Pred M (fun ρ =>
      ∀ β ∈ ρ 0, ∃ s ∈ ρ 0, β ∈ s ∧ (∀ z ∈ β, z ∈ s) ∧ (∀ z ∈ s, z ∈ β ∨ z = β)) :=
    Delta0Pred.ball hT 0 (Delta0Pred.bex hT 1
      ((Delta0Pred.mem hNe 1 0).and
        ((Delta0Pred.ball hT 1 (Delta0Pred.mem hNe 0 1)).and
          (Delta0Pred.ball hT 0 ((Delta0Pred.mem hNe 0 2).or (Delta0Pred.eq hNe 0 2))))))
  refine (hOrd.and (hNe0.and hSuccExact)).of_iff fun ρ _ => ?_
  simp only [IsLimitOrd]
  refine and_congr_right fun _ => and_congr ?_ ?_
  · constructor
    · rintro ⟨x, hx, _⟩ heq; exact ZFSet.notMem_empty x (heq ▸ hx)
    · intro hne
      by_contra h
      exact hne (ZFSet.ext fun x => ⟨fun hx => (h ⟨x, hx, trivial⟩).elim,
        fun hx => (ZFSet.notMem_empty x hx).elim⟩)
  · refine forall_congr' fun β => imp_congr_right fun _ => ?_
    constructor
    · rintro ⟨s, hs, hβs, hsub, hsup⟩
      have hsEq : s = zfSucc β := by
        ext z; rw [mem_zfSucc]
        exact ⟨fun hz => (hsup z hz).elim Or.inr Or.inl,
          fun h => h.elim (fun h => h ▸ hβs) (fun h => hsub z h)⟩
      exact hsEq ▸ hs
    · intro hs
      exact ⟨zfSucc β, hs, mem_zfSucc_self β,
        fun z hz => mem_zfSucc.mpr (Or.inr hz),
        fun z hz => (mem_zfSucc.mp hz).elim Or.inr Or.inl⟩

/-- `IsHigherSouslinCond M κ` is `Definable2 M`. -/
lemma definable2_isHigherSouslinCond {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) :
    Definable2 M (IsHigherSouslinCond M κ) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpOrd : ZFSet.IsOrdinal κp := (isCardinalIn_cardSuccIn hκM).1
  have hBinM : binSeqsLtIn M κp ∈ M := binSeqsLtIn_mem hκpM
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1M : ({∅} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  have hPowInjM : TransitiveModel.powersetIn M (ZFSet.prod (binSeqsLtIn M κp) κ) ∈ M :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hBinM hκM)
  have hPowCofM : TransitiveModel.powersetIn M (ZFSet.prod κ κp) ∈ M :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM hκpM)
  have hC1 : Delta0Pred M (fun ρ => ρ 0 ∈ κp) := Delta0Pred.mem_const hκpM 0
  have hC3 : Delta0Pred M (fun ρ => ρ 1 ⊆ binSeqsLtIn M κp) :=
    Delta0Pred.ball hT 1 (Delta0Pred.mem_const hBinM 0)
  have hC4 : Delta0Pred M (fun ρ => ∀ u ∈ ρ 1, dom u ⊆ ρ 0) :=
    (Delta0Pred.ball hT 1 (Delta0Pred.ball hT 0 (Delta0Pred.ball hT 0 (Delta0Pred.ball hT 0
      (Delta0Pred.ball hT 2 (Delta0Pred.ball hT 0
        ((Delta0Pred.isPair hT hNe 2 0 4).imp (Delta0Pred.mem hNe 2 6)))))))).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ]
      refine forall_congr' fun u => imp_congr_right fun _ => ?_
      constructor
      · intro h a ha
        obtain ⟨b, hab⟩ := mem_dom.mp ha
        exact h (ZFSet.pair a b) hab {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, b} (ZFSet.mem_pair.mpr (Or.inr rfl)) b
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl
      · intro h p hp _ _ a _ _ _ b _ hpeq
        exact h (mem_dom.mpr ⟨b, hpeq ▸ hp⟩)
  have hC5 : Delta0Pred M (fun ρ =>
      ∃ f ∈ TransitiveModel.powersetIn M (ZFSet.prod (binSeqsLtIn M κp) κ),
        IsInjection (ρ 1) κ f) :=
    (Delta0Pred.bex_const hT hPowInjM
      (((delta0Pred_isFunc hκM).reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        (Delta0Pred.ball hT 2 (Delta0Pred.ball hT 3 (Delta0Pred.ball_const hT hκM
          ((Delta0Pred.pair_mem hT hNe 2 0 3).imp
            ((Delta0Pred.pair_mem hT hNe 1 0 3).imp (Delta0Pred.eq hNe 2 1)))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, IsInjection]
  have hC6 : Delta0Pred M (fun ρ => (∅ : ZFSet.{u}) ∈ ρ 1) :=
    (Delta0Pred.mem hNe 0 2).spec h0M
  have hC7 : Delta0Pred M (fun ρ => ∀ u ∈ ρ 1, ∀ β ∈ dom u, restrict u β ∈ ρ 1) :=
    (Delta0Pred.ball hT 1 (Delta0Pred.ball hT 0 (Delta0Pred.ball hT 0 (Delta0Pred.ball hT 0
      ((Delta0Pred.mem_dom hT hNe 0 3).imp
        (Delta0Pred.bex hT 5 (Delta0Pred.isRestrict hT hNe 4 1 0))))))).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ]
      refine forall_congr' fun u => imp_congr_right fun _ => ?_
      constructor
      · intro h β hβ
        obtain ⟨b, hβb⟩ := mem_dom.mp hβ
        obtain ⟨g, hgt, hg⟩ := h (ZFSet.pair β b) hβb {β} (ZFSet.mem_pair.mpr (Or.inl rfl)) β
          (ZFSet.mem_singleton.mpr rfl) hβ
        exact hg ▸ hgt
      · intro h _ _ _ _ β _ hβ
        exact ⟨restrict u β, h β hβ, rfl⟩
  have hC8 : Delta0Pred M (fun ρ =>
      ∀ u ∈ ρ 1, dom u ∈ ρ 0 → extBin u ∅ ∈ ρ 1 ∧ extBin u {∅} ∈ ρ 1) :=
    (Delta0Pred.ball hT 1
      ((Delta0Pred.bex hT 1 (Delta0Pred.isDom hT hNe 1 0)).imp
        ((delta0Pred_extBin_mem_const h0M 0 2).and
          (delta0Pred_extBin_mem_const h1M 0 2)))).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ]
      refine forall_congr' fun u => imp_congr_right fun _ => imp_congr_left ?_
      exact ⟨fun ⟨d, hd, hdeq⟩ => hdeq ▸ hd, fun h => ⟨dom u, h, rfl⟩⟩
  have hC9 : Delta0Pred M (fun ρ => ∀ u ∈ ρ 1, ∃ v ∈ ρ 1, dom v = ρ 0 ∧ u ⊆ v) :=
    (Delta0Pred.ball hT 1 (Delta0Pred.bex hT 2
      ((Delta0Pred.isDom hT hNe 0 2).and
        (Delta0Pred.ball hT 1 (Delta0Pred.mem hNe 0 1))))).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ]
      refine forall_congr' fun u => imp_congr_right fun _ =>
        exists_congr fun v => and_congr_right fun _ =>
          and_congr (by rw [eq_comm]) Iff.rfl
  have hSmallCof : Delta0Pred M (fun ρ =>
      ∃ θ ∈ κ, ∃ f ∈ TransitiveModel.powersetIn M (ZFSet.prod κ κp),
        ZFSet.IsFunc θ (ρ 0) f ∧
        ∀ β ∈ ρ 0, ∃ ξ ∈ θ, ∃ δ ∈ ρ 0, ZFSet.pair ξ δ ∈ f ∧ β ∈ δ) :=
    (Delta0Pred.bex_const hT hκM
      (Delta0Pred.bex_const hT hPowCofM
        (((delta0Pred_isFunc_var).reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
          (Delta0Pred.ball hT 2
            (Delta0Pred.bex hT 2
              (Delta0Pred.bex hT 4
                ((Delta0Pred.pair_mem hT hNe 1 0 3).and
                  (Delta0Pred.mem hNe 2 0)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hC10 : Delta0Pred M (fun ρ =>
      ∀ γ ∈ κp, γ ⊆ ρ 0 → IsLimitOrd γ →
        (∃ θ ∈ κ, ∃ f ∈ TransitiveModel.powersetIn M (ZFSet.prod κ κp),
          ZFSet.IsFunc θ γ f ∧
          ∀ β ∈ γ, ∃ ξ ∈ θ, ∃ δ ∈ γ, ZFSet.pair ξ δ ∈ f ∧ β ∈ δ) →
        ∀ b ∈ binSeqsLtIn M κp, dom b = γ → (∀ β ∈ γ, restrict b β ∈ ρ 1) → b ∈ ρ 1) :=
    (Delta0Pred.ball_const hT hκpM
      ((Delta0Pred.ball hT 0 (Delta0Pred.mem hNe 0 2)).imp
        (delta0Pred_isLimitOrd.imp
          (hSmallCof.imp
            (Delta0Pred.ball_const hT hBinM
              ((Delta0Pred.isDom hT hNe 0 1).imp
                ((Delta0Pred.ball hT 1
                  (Delta0Pred.bex hT 4 (Delta0Pred.isRestrict hT hNe 2 1 0))).imp
                  (Delta0Pred.mem hNe 0 3)))))))).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ]
      refine forall_congr' fun γ => imp_congr_right fun _ =>
        imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          forall_congr' fun b => imp_congr_right fun _ =>
            imp_congr (by rw [eq_comm]) (imp_congr_left ?_)
      refine forall_congr' fun β => imp_congr_right fun _ => ?_
      exact ⟨fun ⟨g, hgt, hg⟩ => hg ▸ hgt, fun h => ⟨_, h, rfl⟩⟩
  have hCofIff : ∀ γ ∈ κp,
      (∃ θ ∈ κ, ∃ f ∈ TransitiveModel.powersetIn M (ZFSet.prod κ κp),
        ZFSet.IsFunc θ γ f ∧
        ∀ β ∈ γ, ∃ ξ ∈ θ, ∃ δ ∈ γ, ZFSet.pair ξ δ ∈ f ∧ β ∈ δ) ↔
      HasSmallCofinalityIn M κ γ := by
    intro γ hγ
    have hγM : γ ∈ M := hT hκpM hγ
    constructor
    · rintro ⟨θ, hθ, f, hfIn, hfFunc, hcof⟩
      have hθM : θ ∈ M := hT hκM hθ
      have hfM : f ∈ M :=
        ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hκpM)).mp hfIn).1
      refine ⟨θ, hθ, f, (TransitiveModel.mem_funsIn hθM hγM).mpr ⟨hfM, hfFunc⟩, fun β hβ => ?_⟩
      obtain ⟨ξ, hξ, δ, _, hξδ, hβδ⟩ := hcof β hβ
      exact ⟨ξ, hξ, by rwa [apply_eq_of_mem (isFunction_of_isFunc hfFunc) hξδ]⟩
    · rintro ⟨θ, hθ, f, hfIn, hcof⟩
      have hθM : θ ∈ M := hT hκM hθ
      obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hθM hγM).mp hfIn
      have hfSub : f ⊆ ZFSet.prod κ κp := fun z hz => by
        obtain ⟨ξ, hξ, δ, hδ, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr
          ⟨hκOrd.isTransitive _ hθ hξ, hκpOrd.isTransitive _ hγ hδ⟩
      refine ⟨θ, hθ, f,
        (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hκpM)).mpr ⟨hfM, hfSub⟩,
        hfFunc, fun β hβ => ?_⟩
      obtain ⟨ξ, hξ, hβap⟩ := hcof β hβ
      have hξap : ZFSet.pair ξ (apply f ξ) ∈ f :=
        pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hξ)
      exact ⟨ξ, hξ, apply f ξ, (ZFSet.pair_mem_prod.mp (hfFunc.1 hξap)).2, hξap, hβap⟩
  refine ((hC1.and (hC3.and (hC4.and (hC5.and (hC6.and (hC7.and
    (hC8.and (hC9.and hC10))))))))).toDefinable.of_iff fun ρ hρ => ?_
  have htM : ρ 1 ∈ M := hρ 1
  simp only [IsHigherSouslinCond, κp]
  refine and_congr_right fun _ => ⟨fun ⟨h3, h4, h5, h6, h7, h8, h9, h10⟩ => ?_,
    fun ⟨_, h3, h4, h5, h6, h7, h8, h9, h10⟩ => ?_⟩
  · refine ⟨htM, h3, h4, ?_, h6, h7, h8, h9, fun γ hγ hγα hlim hcof =>
      h10 γ hγ hγα hlim ((hCofIff γ hγ).mpr hcof)⟩
    obtain ⟨f, hfIn, hfInj⟩ := h5
    exact ⟨f, ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hBinM hκM)).mp hfIn).1,
      hfInj⟩
  · refine ⟨h3, h4, ?_, h6, h7, h8, h9, fun γ hγ hγα hlim hcof =>
      h10 γ hγ hγα hlim ((hCofIff γ hγ).mp hcof)⟩
    obtain ⟨f, hfM, hfInj⟩ := h5
    have hfSub : f ⊆ ZFSet.prod (binSeqsLtIn M κp) κ := fun z hz => by
      obtain ⟨u, hu, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨h3 hu, hξ⟩
    exact ⟨f, (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hBinM hκM)).mpr
      ⟨hfM, hfSub⟩, hfInj⟩

/-- The trivial root condition `(∅, {∅})` satisfies `IsHigherSouslinCond M κ`. -/
private lemma isHigherSouslinCond_one {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) :
    IsHigherSouslinCond M κ ∅ {∅} := by
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpOrd : ZFSet.IsOrdinal κp := (isCardinalIn_cardSuccIn hκM).1
  have h0κp : (∅ : ZFSet.{u}) ∈ κp :=
    hκpOrd.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1) (hWκ (zfNat_mem_omega 0))
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hSingM : ({∅} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  have h0Bin : (∅ : ZFSet.{u}) ∈ binSeqsLtIn M κp :=
    (mem_binSeqsLtIn hκpM hκpOrd).mpr
      ⟨h0M, ∅, h0κp, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  have hDom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext x; simp only [mem_dom, ZFSet.notMem_empty,
      exists_const]
  have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 0)
  have hInj : HasInjectionIn M ({∅} : ZFSet.{u}) κ := by
    refine ⟨{ZFSet.pair ∅ ∅}, TransitiveModel.singleton_mem (TransitiveModel.pair_mem h0M h0M),
      ⟨fun z hz => (ZFSet.mem_singleton.mp hz) ▸
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, h0κ⟩,
       fun x hx => ⟨∅, ZFSet.mem_singleton.mpr (by rw [ZFSet.mem_singleton.mp hx]),
        fun y hy => (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩⟩,
      fun x₁ hx₁ x₂ hx₂ _ _ _ _ => (ZFSet.mem_singleton.mp hx₁).trans
        (ZFSet.mem_singleton.mp hx₂).symm⟩
  refine ⟨h0κp, hSingM, fun u hu => (ZFSet.mem_singleton.mp hu) ▸ h0Bin,
    fun u hu => by rw [ZFSet.mem_singleton.mp hu, hDom0], hInj,
    ZFSet.mem_singleton.mpr rfl,
    fun u hu β hβ => by
      rw [ZFSet.mem_singleton.mp hu, hDom0] at hβ; exact (ZFSet.notMem_empty _ hβ).elim,
    fun u hu hdom => by
      rw [ZFSet.mem_singleton.mp hu, hDom0] at hdom; exact (ZFSet.notMem_empty _ hdom).elim,
    fun u hu => ⟨∅, ZFSet.mem_singleton.mpr rfl, hDom0, by rw [ZFSet.mem_singleton.mp hu]⟩,
    fun γ _ hγ0 hlim => (hlim.2.1 (ZFSet.ext fun z =>
      ⟨fun hz => (ZFSet.notMem_empty z (hγ0 hz)).elim,
       fun hz => (ZFSet.notMem_empty z hz).elim⟩)).elim⟩

/-- The forcing poset `higherSouslinPoset M κ` for adding a normal binary `κ⁺`-Souslin tree
over a model `M` of `GCH` (for a regular uncountable cardinal `κ ∈ M`). -/
def higherSouslinPoset (M : Set ZFSet.{u}) [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) : ForcingPoset M where
  P := ZFSet.sep (fun p => ∃ α ∈ cardSuccIn M κ,
      ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)),
        p = ZFSet.pair α t ∧ IsHigherSouslinCond M κ α t)
    (ZFSet.prod (cardSuccIn M κ) (TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ))))
  le := ZFSet.sep (fun pr =>
      ∃ αq ∈ cardSuccIn M κ, ∃ tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)),
      ∃ αp ∈ cardSuccIn M κ, ∃ tp ∈ TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)),
        pr = ZFSet.pair (ZFSet.pair αq tq) (ZFSet.pair αp tp) ∧
        IsHigherSouslinCond M κ αq tq ∧ IsHigherSouslinCond M κ αp tp ∧
        αp ⊆ αq ∧ tp ⊆ tq ∧ ∀ u ∈ tq, (u ∈ tp ↔ dom u ⊆ αp))
    (ZFSet.prod
      (ZFSet.prod (cardSuccIn M κ)
        (TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ))))
      (ZFSet.prod (cardSuccIn M κ)
        (TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)))))
  one := ZFSet.pair ∅ {∅}
  one_mem := TransitiveModel.pair_mem (TransitiveModel.empty_mem M)
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))
  le_subset := fun pr hpr => by
    obtain ⟨_, αq, hαq, tq, htq, αp, hαp, tp, htp, rfl, hCq, hCp, _, _, _⟩ :=
      ZFSet.mem_sep.mp hpr
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαq, htq⟩, αq, hαq, tq, htq, rfl, hCq⟩,
       ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαp, htp⟩, αp, hαp, tp, htp, rfl, hCp⟩⟩
  P_mem := by
    have hT := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    let κp := cardSuccIn M κ
    have hκpM : κp ∈ M := cardSuccIn_mem hκM
    have hPowBinM : TransitiveModel.powersetIn M (binSeqsLtIn M κp) ∈ M :=
      TransitiveModel.powersetIn_mem (binSeqsLtIn_mem hκpM)
    have hCond := definable2_isHigherSouslinCond hκM hκCard.1
    have hD : Definable1 M (fun p => ∃ α ∈ κp,
        ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
          p = ZFSet.pair α t ∧ IsHigherSouslinCond M κ α t) :=
      (DefinablePred.bex_const hT hκpM
        (DefinablePred.bex_const hT hPowBinM
          ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
            (hCond.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hκpM hPowBinM)
  le_mem := by
    have hT := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    let κp := cardSuccIn M κ
    have hκpM : κp ∈ M := cardSuccIn_mem hκM
    have hPowBinM : TransitiveModel.powersetIn M (binSeqsLtIn M κp) ∈ M :=
      TransitiveModel.powersetIn_mem (binSeqsLtIn_mem hκpM)
    have hAmbM : ZFSet.prod κp (TransitiveModel.powersetIn M (binSeqsLtIn M κp)) ∈ M :=
      TransitiveModel.prod_mem hκpM hPowBinM
    have hCond := definable2_isHigherSouslinCond hκM hκCard.1
    -- `dom u ⊆ αp` is `Δ₀` on variables `(u, αp)` = `(0, 2)`:
    have hDomSub : Delta0Pred M (fun ρ => dom (ρ 0) ⊆ ρ 2) :=
      (Delta0Pred.ball hT 0 (Delta0Pred.ball hT 0 (Delta0Pred.ball hT 0
        (Delta0Pred.ball hT 2 (Delta0Pred.ball hT 0
          ((Delta0Pred.isPair hT hNe 2 0 4).imp (Delta0Pred.mem hNe 2 7))))))).of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ]
        constructor
        · intro h a ha
          obtain ⟨b, hab⟩ := mem_dom.mp ha
          exact h (ZFSet.pair a b) hab {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
            (ZFSet.mem_singleton.mpr rfl) {a, b} (ZFSet.mem_pair.mpr (Or.inr rfl)) b
            (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl
        · intro h p hp _ _ a _ _ _ b _ hpeq
          exact h (mem_dom.mpr ⟨b, hpeq ▸ hp⟩)
    -- Quantify `q, p ∈ Amb`, `αq, αp ∈ κp`, `tq, tp ∈ PowBin`!
    -- Variables inside all 6 `bex`:
    -- 0 = tp, 1 = αp, 2 = tq, 3 = αq, 4 = p, 5 = q, 6 = pr
    have hInner : DefinablePred M (fun ρ =>
        ρ 6 = ZFSet.pair (ρ 5) (ρ 4) ∧
        ρ 5 = ZFSet.pair (ρ 3) (ρ 2) ∧
        ρ 4 = ZFSet.pair (ρ 1) (ρ 0) ∧
        IsHigherSouslinCond M κ (ρ 3) (ρ 2) ∧
        IsHigherSouslinCond M κ (ρ 1) (ρ 0) ∧
        ρ 1 ⊆ ρ 3 ∧ ρ 0 ⊆ ρ 2 ∧
        ∀ u ∈ ρ 2, (u ∈ ρ 0 ↔ dom u ⊆ ρ 1)) :=
      ((Delta0Pred.isPair hT hNe 5 4 6).toDefinable.and
        ((Delta0Pred.isPair hT hNe 3 2 5).toDefinable.and
          ((Delta0Pred.isPair hT hNe 1 0 4).toDefinable.and
            ((hCond.reindex (fun | 0 => 3 | 1 => 2 | n => n)).and
              ((hCond.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                ((Delta0Pred.ball hT 1 (Delta0Pred.mem hNe 0 4)).toDefinable.and
                  ((Delta0Pred.ball hT 0 (Delta0Pred.mem hNe 0 3)).toDefinable.and
                    (Delta0Pred.ball hT 2
                      ((Delta0Pred.mem hNe 0 1).iff hDomSub)).toDefinable))))))).of_iff
        fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ZFSet.subset_def]
    have hD : Definable1 M (fun pr =>
        ∃ q ∈ ZFSet.prod κp (TransitiveModel.powersetIn M (binSeqsLtIn M κp)),
        ∃ p ∈ ZFSet.prod κp (TransitiveModel.powersetIn M (binSeqsLtIn M κp)),
        ∃ αq ∈ κp, ∃ tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
        ∃ αp ∈ κp, ∃ tp ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
          pr = ZFSet.pair q p ∧ q = ZFSet.pair αq tq ∧ p = ZFSet.pair αp tp ∧
          IsHigherSouslinCond M κ αq tq ∧ IsHigherSouslinCond M κ αp tp ∧
          αp ⊆ αq ∧ tp ⊆ tq ∧ ∀ u ∈ tq, (u ∈ tp ↔ dom u ⊆ αp)) :=
      (DefinablePred.bex_const hT hAmbM (DefinablePred.bex_const hT hAmbM
        (DefinablePred.bex_const hT hκpM (DefinablePred.bex_const hT hPowBinM
          (DefinablePred.bex_const hT hκpM (DefinablePred.bex_const hT hPowBinM hInner)))))).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun pr _ => ?_)
      (TransitiveModel.prod_mem hAmbM hAmbM)
    constructor
    · rintro ⟨_, _, _, _, αq, hαq, tq, htq, αp, hαp, tp, htp, hpr, hq, hp', h⟩
      rw [hq, hp'] at hpr
      exact ⟨αq, hαq, tq, htq, αp, hαp, tp, htp, hpr, h⟩
    · rintro ⟨αq, hαq, tq, htq, αp, hαp, tp, htp, hpr, h⟩
      exact ⟨ZFSet.pair αq tq, ZFSet.pair_mem_prod.mpr ⟨hαq, htq⟩,
        ZFSet.pair αp tp, ZFSet.pair_mem_prod.mpr ⟨hαp, htp⟩,
        αq, hαq, tq, htq, αp, hαp, tp, htp, hpr, rfl, rfl, h⟩
  one_mem_P := by
    let κp := cardSuccIn M κ
    have hCond0 := isHigherSouslinCond_one hκM hκCard hWκ
    have hSingIn : ({∅} : ZFSet.{u}) ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn (binSeqsLtIn_mem (cardSuccIn_mem hκM))).mpr
        ⟨hCond0.2.1, hCond0.2.2.1⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hCond0.1, hSingIn⟩,
      ∅, hCond0.1, {∅}, hSingIn, rfl, hCond0⟩
  le_refl := by
    intro p hp
    obtain ⟨hpair, α, hα, t, ht, rfl, hCond⟩ := ZFSet.mem_sep.mp hp
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpair, hpair⟩,
      α, hα, t, ht, α, hα, t, ht, rfl, hCond, hCond, fun _ h => h, fun _ h => h,
      fun u hu => ⟨fun _ => hCond.2.2.2.1 u hu, fun _ => hu⟩⟩
  le_trans := by
    intro r q p hrq hqp
    obtain ⟨hpr1, αr, hαr, tr, htr, αq, hαq, tq, htq, hp1, hCr, hCq, hαqr, htqr, hRes1⟩ :=
      ZFSet.mem_sep.mp hrq
    obtain ⟨hpr2, αq', _, tq', _, αp, hαp, tp, htp, hp2, _, hCp, hαpq, htpq, hRes2⟩ :=
      ZFSet.mem_sep.mp hqp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨hqq', rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqq'
    refine ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp hpr1).1, (ZFSet.pair_mem_prod.mp hpr2).2⟩,
        αr, hαr, tr, htr, αp, hαp, tp, htp, rfl, hCr, hCp,
        fun z hz => hαqr (hαpq hz), fun u hu => htqr (htpq hu), fun u hu => ?_⟩
    constructor
    · intro hup
      exact hCp.2.2.2.1 u hup
    · intro hdom
      have huq : u ∈ tq := (hRes1 u hu).mpr (fun z hz => hαpq (hdom hz))
      exact (hRes2 u huq).mpr hdom
  le_one := by
    intro p hp
    let κp := cardSuccIn M κ
    have hκpM : κp ∈ M := cardSuccIn_mem hκM
    have hκpOrd : ZFSet.IsOrdinal κp := (isCardinalIn_cardSuccIn hκM).1
    have hCond0 := isHigherSouslinCond_one hκM hκCard hWκ
    have hSingIn : ({∅} : ZFSet.{u}) ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mpr ⟨hCond0.2.1, hCond0.2.2.1⟩
    have hDom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext x; simp only [mem_dom, ZFSet.notMem_empty,
        exists_const]
    obtain ⟨hpair, α, hα, t, ht, rfl, hCond⟩ := ZFSet.mem_sep.mp hp
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hpair, ZFSet.pair_mem_prod.mpr ⟨hCond0.1, hSingIn⟩⟩,
      α, hα, t, ht, ∅, hCond0.1, {∅}, hSingIn, rfl, hCond, hCond0,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun u hu => (ZFSet.mem_singleton.mp hu) ▸ hCond.2.2.2.2.2.1, fun u hu => ?_⟩
    constructor
    · intro hu0; rw [ZFSet.mem_singleton.mp hu0, hDom0]
    · intro hdom
      obtain ⟨_, β, _, huFunc⟩ := (mem_binSeqsLtIn hκpM hκpOrd).mp (hCond.2.2.1 hu)
      have hβ0 : β = ∅ := by
        ext x; exact ⟨fun hx => hdom (dom_eq_of_isFunc huFunc ▸ hx),
          fun hx => (ZFSet.notMem_empty x hx).elim⟩
      rw [ZFSet.mem_singleton]
      ext z
      exact ⟨fun hz => by
        obtain ⟨x, hx, _, _, rfl⟩ := ZFSet.mem_prod.mp (huFunc.1 hz)
        exact (ZFSet.notMem_empty x (hβ0 ▸ hx)).elim,
        fun hz => (ZFSet.notMem_empty _ hz).elim⟩

lemma mem_higherSouslinPoset_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) {p : ZFSet.{u}} :
    p ∈ (higherSouslinPoset M hκM hκCard hWκ).P ↔
      ∃ α t, p = ZFSet.pair α t ∧ IsHigherSouslinCond M κ α t := by
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  dsimp only [higherSouslinPoset]
  constructor
  · intro hp
    obtain ⟨_, α, _, t, _, rfl, hCond⟩ := ZFSet.mem_sep.mp hp
    exact ⟨α, t, rfl, hCond⟩
  · rintro ⟨α, t, rfl, hCond⟩
    have htIn : t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mpr ⟨hCond.2.1, hCond.2.2.1⟩
    exact ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hCond.1, htIn⟩, α, hCond.1, t, htIn, rfl, hCond⟩

lemma le_higherSouslinPoset_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) {αq tq αp tp : ZFSet.{u}} :
    (higherSouslinPoset M hκM hκCard hWκ).Le (ZFSet.pair αq tq) (ZFSet.pair αp tp) ↔
      IsHigherSouslinCond M κ αq tq ∧ IsHigherSouslinCond M κ αp tp ∧
      αp ⊆ αq ∧ tp ⊆ tq ∧ ∀ u ∈ tq, (u ∈ tp ↔ dom u ⊆ αp) := by
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  dsimp only [higherSouslinPoset, ForcingPoset.Le]
  constructor
  · intro hle
    obtain ⟨_, αq', _, tq', _, αp', _, tp', _, hp, hCq, hCp, hsub, htSub, hres⟩ :=
      ZFSet.mem_sep.mp hle
    obtain ⟨hq, hp'⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact ⟨hCq, hCp, hsub, htSub, hres⟩
  · rintro ⟨hCq, hCp, hsub, htSub, hres⟩
    have htqIn : tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mpr ⟨hCq.2.1, hCq.2.2.1⟩
    have htpIn : tp ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mpr ⟨hCp.2.1, hCp.2.2.1⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hCq.1, htqIn⟩, ZFSet.pair_mem_prod.mpr ⟨hCp.1, htpIn⟩⟩,
      αq, hCq.1, tq, htqIn, αp, hCp.1, tp, htpIn, rfl, hCq, hCp, hsub, htSub, hres⟩

end HigherSouslinPoset

end TopologyByExample.Forcing
