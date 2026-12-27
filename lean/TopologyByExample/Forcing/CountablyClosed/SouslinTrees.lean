/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FunctionsGCH
public import TopologyByExample.Forcing.Cohen.Power
public import TopologyByExample.Forcing.Cohen.Size
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
public import TopologyByExample.Forcing.Preservation.CountablyClosed
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Countably closed forcing keeps Souslin trees

A countably closed forcing preserves normal binary Souslin trees.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section CountablyClosedForcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Preservation of Normal Binary Souslin Trees under Countably Closed Forcing -/

theorem b2_definable2_forcesCheckMem (poset : ForcingPoset M) {τ : ZFSet.{u}}
    (hτM : τ ∈ M) :
    Definable2 M (fun q y => ForcesMem poset q (check poset.one y) τ) := by
  have hCk := definable2_check (M := M) poset.one_mem
  have hFM := definable3_forcesMem poset
  have hFMτ : Definable2 M (fun q op => ForcesMem poset q op τ) := by
    have h := (hFM.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM
    exact h.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : DefinablePred M (fun ρ =>
      ∃ cy ∈ M, cy = check poset.one (ρ 1) ∧ ForcesMem poset (ρ 0) cy τ) :=
    (DefinablePred.ex ((hCk.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
      (hFMτ.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ =>
    ⟨fun ⟨_, _, hEq, hF⟩ => by dsimp only at hEq hF ⊢; rw [← hEq]; exact hF,
     fun hF => ⟨_, check_mem poset.one_mem (hρ 1), rfl, hF⟩⟩

theorem b2_empty_mem_souslinTree {T : ZFSet.{u}} (hT : IsBinarySouslinTreeIn M T) :
    (∅ : ZFSet.{u}) ∈ T := by
  have hex : ∃ t, t ∈ T := by
    by_contra hno; push Not at hno
    apply hT.2.1; ext z; simp only [hno z, ZFSet.notMem_empty]
  obtain ⟨t, htT⟩ := hex
  obtain ⟨α, hα1, htF⟩ := hT.1 t htT
  by_cases hα0 : α = ∅
  · subst hα0
    have ht0 : t = ∅ := by
      ext z; simp only [ZFSet.notMem_empty, iff_false]
      intro hz
      obtain ⟨γ, hγ, _, _, _⟩ := ZFSet.mem_prod.mp (htF.1 hz)
      exact ZFSet.notMem_empty γ hγ
    exact ht0 ▸ htT
  · have h0α : (∅ : ZFSet.{u}) ∈ α := by
      rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty
        (isOrdinal_aleph1In.mem hα1) with h | h | h
      · exact h
      · exact (hα0 h.symm).elim
      · exact (ZFSet.notMem_empty _ h).elim
    have h0Dom : (∅ : ZFSet.{u}) ∈ dom t := by rw [dom_eq_of_isFunc htF]; exact h0α
    have hInit := hT.2.2.1 t htT ∅ h0Dom
    have hEq0 : ZFSet.sep (fun p => ∃ γ ∈ (∅ : ZFSet.{u}), ∃ b ∈ zfNat.{u} 2,
        p = ZFSet.pair γ b) t = ∅ := by
      ext z; simp only [ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
      rintro ⟨_, _, hγ, _⟩; exact hγ
    exact hEq0 ▸ hInit

/-- Reversed-inclusion forcing poset on a normal binary Souslin tree `T ∈ M` (top element `∅`). -/
private def b2TreePoset (M : Set ZFSet.{u}) [TransitiveModel M] {T : ZFSet.{u}}
    (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T) : ForcingPoset M where
  P := T
  le := ZFSet.sep (fun pr => ∃ s ∈ T, ∃ t ∈ T, pr = ZFSet.pair s t ∧ t ⊆ s) (ZFSet.prod T T)
  one := ∅
  P_mem := hTM
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hP : Definable1 M (fun pr => ∃ s ∈ T, ∃ t ∈ T, pr = ZFSet.pair s t ∧ t ⊆ s) :=
      (Delta0Pred.bex_const hTrans hTM (Delta0Pred.bex_const hTrans hTM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hTM hTM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := b2_empty_mem_souslinTree hT
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp =>
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, p', hp', q', _, h1, hSub1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨_, q'', _, r', hr', h2, hSub2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun x hx => hSub1 (hSub2 hx)⟩
  le_one := fun p hp => ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hp, b2_empty_mem_souslinTree hT⟩,
      p, hp, ∅, b2_empty_mem_souslinTree hT, rfl, ZFSet.empty_subset p⟩

private theorem b2TreePoset_le_iff {T : ZFSet.{u}} (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T)
    {s t : ZFSet.{u}} :
    (b2TreePoset M hTM hT).Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s := by
  change ZFSet.pair s t ∈ (b2TreePoset M hTM hT).le ↔ _
  dsimp only [b2TreePoset]; rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hs, ht⟩, s', _, t', _, hEq, hSub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact ⟨hs, ht, hSub⟩
  · rintro ⟨hs, ht, hSub⟩; exact ⟨⟨hs, ht⟩, s, hs, t, ht, rfl, hSub⟩

private theorem b2TreePoset_compat_iff {T : ZFSet.{u}} (hTM : T ∈ M)
    (hT : IsBinarySouslinTreeIn M T) {s t : ZFSet.{u}} (hs : s ∈ T) (ht : t ∈ T) :
    (b2TreePoset M hTM hT).Compat s t ↔ s ⊆ t ∨ t ⊆ s := by
  constructor
  · rintro ⟨r, hrT, hrs, hrt⟩
    have hsr : s ⊆ r := ((b2TreePoset_le_iff hTM hT).mp hrs).2.2
    have htr : t ⊆ r := ((b2TreePoset_le_iff hTM hT).mp hrt).2.2
    obtain ⟨α, hα1, hsF⟩ := hT.1 s hs
    obtain ⟨β, hβ1, htF⟩ := hT.1 t ht
    obtain ⟨_, _, hrF⟩ := hT.1 r hrT
    have hFnR := isFunction_of_isFunc hrF
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
        (isOrdinal_aleph1In.mem hβ1) with hlt | rfl | hgt
    · left; intro z hz
      obtain ⟨γ, hγα, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
      have hγβ := (isOrdinal_aleph1In.mem hβ1).isTransitive _ hlt hγα
      obtain ⟨b', hγb', _⟩ := htF.2 γ hγβ
      have hbEq : b = b' := hFnR.2 γ b b' (hsr hz) (htr hγb')
      exact hbEq ▸ hγb'
    · left; intro z hz
      obtain ⟨γ, hγα, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
      obtain ⟨b', hγb', _⟩ := htF.2 γ hγα
      have hbEq : b = b' := hFnR.2 γ b b' (hsr hz) (htr hγb')
      exact hbEq ▸ hγb'
    · right; intro z hz
      obtain ⟨γ, hγβ, b, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hz)
      have hγα := (isOrdinal_aleph1In.mem hα1).isTransitive _ hgt hγβ
      obtain ⟨b', hγb', _⟩ := hsF.2 γ hγα
      have hbEq : b = b' := hFnR.2 γ b b' (htr hz) (hsr hγb')
      exact hbEq ▸ hγb'
  · rintro (h | h)
    · exact ⟨t, ht, (b2TreePoset_le_iff hTM hT).mpr ⟨ht, hs, h⟩,
        (b2TreePoset_le_iff hTM hT).mpr ⟨ht, ht, fun _ x => x⟩⟩
    · exact ⟨s, hs, (b2TreePoset_le_iff hTM hT).mpr ⟨hs, hs, fun _ x => x⟩,
        (b2TreePoset_le_iff hTM hT).mpr ⟨hs, ht, h⟩⟩

private theorem b2_souslin_level_and_below {T α : ZFSet.{u}} (hTM : T ∈ M)
    (hT : IsBinarySouslinTreeIn M T) (hα1 : α ∈ aleph1In M) :
    let L := ZFSet.sep (fun t => dom t = α) T
    let B := ZFSet.sep (fun t => dom t ∈ α) T
    L ∈ M ∧ (∃ t, t ∈ L) ∧ IsCountableIn M L ∧ B ∈ M ∧ IsCountableIn M B := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hαM : α ∈ M := hTrans aleph1In_mem hα1
  let L := ZFSet.sep (fun t => dom t = α) T
  let B := ZFSet.sep (fun t => dom t ∈ α) T
  have hLM : L ∈ M := TransitiveModel.sep_mem_of_definable
    (((Delta0Pred.isDom hTrans hNe 1 0).spec hαM).toDefinable.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, eq_comm]) hTM
  have hBM : B ∈ M := by
    have hP : Definable1 M (fun t => ∃ d ∈ α, d = dom t) :=
      (Delta0Pred.bex_const hTrans hαM (Delta0Pred.isDom hTrans hNe 1 0)).toDefinable
    exact TransitiveModel.sep_mem_of_definable (hP.of_iff fun ρ _ =>
      ⟨fun ⟨d, hd, hEq⟩ => hEq ▸ hd, fun h => ⟨dom (ρ 0), h, rfl⟩⟩) hTM
  have hLNe : ∃ t, t ∈ L := by
    have h0T : (∅ : ZFSet.{u}) ∈ T := b2_empty_mem_souslinTree hT
    have hdom0 : dom (∅ : ZFSet.{u}) ⊆ α := fun z hz => by
      obtain ⟨y, hy⟩ := mem_dom.mp hz; exact (ZFSet.notMem_empty _ hy).elim
    obtain ⟨s, hsT, hsDom, _⟩ := hT.2.2.2.2.1 ∅ h0T α hα1 hdom0
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hsT, hsDom⟩⟩
  have hLevelCnt : ∀ β ∈ aleph1In M, IsCountableIn M (ZFSet.sep (fun t => dom t = β) T) := by
    intro β hβ1
    have hβM : β ∈ M := hTrans aleph1In_mem hβ1
    have hLβM : ZFSet.sep (fun t => dom t = β) T ∈ M := TransitiveModel.sep_mem_of_definable
      (((Delta0Pred.isDom hTrans hNe 1 0).spec hβM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, eq_comm]) hTM
    refine hT.2.2.2.2.2 _ hLβM ZFSet.sep_subset fun s hs t ht hne hst => hne ?_
    obtain ⟨hsT, hsDom⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨htT, htDom⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨γs, _, hsF⟩ := hT.1 s hsT
    obtain ⟨γt, _, htF⟩ := hT.1 t htT
    have hEqs : γs = β := (dom_eq_of_isFunc hsF).symm.trans hsDom
    have hEqt : γt = β := (dom_eq_of_isFunc htF).symm.trans htDom
    subst hEqs; subst hEqt
    ext z; refine ⟨fun h => hst h, fun hzt => ?_⟩
    obtain ⟨δ, hδβ, b, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hzt)
    obtain ⟨b', hδb', _⟩ := hsF.2 δ hδβ
    have hbEq : b = b' := (isFunction_of_isFunc htF).2 δ b b' hzt (hst hδb')
    exact hbEq ▸ hδb'
  have hLCnt : IsCountableIn M L := hLevelCnt α hα1
  -- `B = ⋃_{β ∈ α} L_β` is a countable union of countable sets!
  have hBCnt : IsCountableIn M B := by
    let F := ZFSet.sep (fun pr => ∃ β ∈ α, ∃ S ∈ TransitiveModel.powersetIn M T,
      pr = ZFSet.pair β S ∧ ∀ t ∈ T, t ∈ S ↔ dom t = β)
      (ZFSet.prod α (TransitiveModel.powersetIn M T))
    have hPTM := TransitiveModel.powersetIn_mem hTM
    have hFM : F ∈ M := by
      have hP : Definable1 M (fun pr => ∃ β ∈ α, ∃ S ∈ TransitiveModel.powersetIn M T,
          pr = ZFSet.pair β S ∧ ∀ t ∈ T, t ∈ S ↔ dom t = β) :=
        ((Delta0Pred.bex_const hTrans hαM (Delta0Pred.bex_const hTrans hPTM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.ball_const hTrans hTM
              ((Delta0Pred.mem hNe 0 1).iff
                (Delta0Pred.isDom hTrans hNe 0 2)))))).toDefinable).of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ, eq_comm]
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hαM hPTM)
    have hFFunc : ZFSet.IsFunc α (TransitiveModel.powersetIn M T) F := by
      refine ⟨ZFSet.sep_subset, fun β hβ => ?_⟩
      have hβ1 := isOrdinal_aleph1In.isTransitive _ hα1 hβ
      have hβM := hTrans aleph1In_mem hβ1
      let Lβ := ZFSet.sep (fun t => dom t = β) T
      have hLβP : Lβ ∈ TransitiveModel.powersetIn M T :=
        (TransitiveModel.mem_powersetIn hTM).mpr
          ⟨TransitiveModel.sep_mem_of_definable
            (((Delta0Pred.isDom hTrans hNe 1 0).spec hβM).toDefinable.of_iff fun _ _ => by
              simp only [envCons_zero, envCons_succ, eq_comm]) hTM, ZFSet.sep_subset⟩
      refine ⟨Lβ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hLβP⟩,
        β, hβ, Lβ, hLβP, rfl, fun t ht => by simp [Lβ, ht]⟩, fun S hS => ?_⟩
      obtain ⟨_, β', _, S', hS'P, hEq, hIff⟩ := ZFSet.mem_sep.mp hS
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hS'Sub := ((TransitiveModel.mem_powersetIn hTM).mp hS'P).2
      ext t; rw [ZFSet.mem_sep]
      exact ⟨fun ht => ⟨hS'Sub ht, (hIff t (hS'Sub ht)).mp ht⟩,
        fun ⟨htT, hd⟩ => (hIff t htT).mpr hd⟩
    have hBSub : B ⊆ ZFSet.sUnion (ran F) := by
      intro t htB
      obtain ⟨htT, hdom⟩ := ZFSet.mem_sep.mp htB
      have hdomDom : dom t ∈ dom F := by rw [dom_eq_of_isFunc hFFunc]; exact hdom
      have hPair := pair_apply_mem (isFunction_of_isFunc hFFunc) hdomDom
      obtain ⟨_, _, _, _, _, hEq, hIff⟩ := ZFSet.mem_sep.mp hPair
      obtain ⟨rfl, hSEq⟩ := ZFSet.pair_inj.mp hEq
      exact ZFSet.mem_sUnion.mpr ⟨apply F (dom t), mem_ran.mpr ⟨dom t, hPair⟩,
        hSEq ▸ (hIff t htT).mpr rfl⟩
    have hRanCnt : IsCountableIn M (ran F) :=
      isCountableIn_of_hasSurjectionIn (ran_mem hFM) hαM
        ⟨F, hFM, ⟨fun z hz => by
          obtain ⟨β, hβ, S, _, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hβ, mem_ran.mpr ⟨β, hz⟩⟩, hFFunc.2⟩,
          fun S hS => let ⟨β, hβS⟩ := mem_ran.mp hS
            ⟨β, (ZFSet.pair_mem_prod.mp (hFFunc.1 hβS)).1, hβS⟩⟩
        (isCountableIn_of_mem_aleph1In hα1)
    have hUCnt : IsCountableIn M (ZFSet.sUnion (ran F)) :=
      isCountableIn_sUnion_of_isCountableIn (ran_mem hFM) hRanCnt fun S hS => by
        obtain ⟨β, hβS⟩ := mem_ran.mp hS
        obtain ⟨_, β', hβ', S', hS'P, hEq, hIff⟩ := ZFSet.mem_sep.mp hβS
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        have hSEq : S = ZFSet.sep (fun t => dom t = β) T := by
          ext t; rw [ZFSet.mem_sep]
          have hSub := ((TransitiveModel.mem_powersetIn hTM).mp hS'P).2
          exact ⟨fun ht => ⟨hSub ht, (hIff t (hSub ht)).mp ht⟩,
            fun ⟨htT, hd⟩ => (hIff t htT).mpr hd⟩
        rw [hSEq]; exact hLevelCnt β (isOrdinal_aleph1In.isTransitive _ hα1 hβ')
    exact isCountableIn_of_subset hBM (TransitiveModel.sUnion_mem (ran_mem hFM)) hBSub hUCnt
  exact ⟨hLM, hLNe, hLCnt, hBM, hBCnt⟩

private theorem b2_souslin_closure_step_cnt (poset : ForcingPoset M)
    {T p₀ S Y : ZFSet.{u}} (hTM : T ∈ M)
    {IsBestAnti : ZFSet.{u} → ZFSet.{u} → Prop}
    {IsBestNext : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hAntiDef : Definable2 M IsBestAnti) (hNextDef : Definable3 M IsBestNext)
    (hAntiSpec : ∀ r ∈ poset.P, poset.Le r p₀ →
      ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
        (∀ A' ∈ TransitiveModel.powersetIn M T, IsBestAnti r A' → A' = A) ∧
        IsCountableIn M A ∧ (∀ s ∈ A, ∃ r' ∈ poset.P, IsBestNext r s r'))
    (hNextSpec : ∀ r ∈ poset.P, poset.Le r p₀ → ∀ s ∈ T, ∀ r' ∈ poset.P,
      IsBestNext r s r' → poset.Le r' r ∧
        ∀ r'' ∈ poset.P, IsBestNext r s r'' → r'' = r')
    (hSP : S ∈ TransitiveModel.powersetIn M poset.P) (hSCnt : IsCountableIn M S)
    (hSLe : ∀ r ∈ S, poset.Le r p₀) (hYP : Y ∈ TransitiveModel.powersetIn M poset.P)
    (hSt : ∀ w ∈ poset.P, w ∈ Y ↔ (w ∈ S ∨ ∃ r ∈ S, ∃ A ∈ TransitiveModel.powersetIn M T,
      IsBestAnti r A ∧ ∃ s ∈ A, IsBestNext r s w)) :
    IsCountableIn M Y ∧ (∀ r ∈ Y, poset.Le r p₀) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hPP := TransitiveModel.powersetIn_mem poset.P_mem
  have hPT := TransitiveModel.powersetIn_mem hTM
  obtain ⟨hSM, hSSub⟩ := (TransitiveModel.mem_powersetIn poset.P_mem).mp hSP
  obtain ⟨hYM, hYSub⟩ := (TransitiveModel.mem_powersetIn poset.P_mem).mp hYP
  have hYLe : ∀ w ∈ Y, poset.Le w p₀ := by
    intro w hwY
    rcases (hSt w (hYSub hwY)).mp hwY with hwS | ⟨r, hrS, A, hAP, _, s, hsA, hNext⟩
    · exact hSLe w hwS
    · have hsT := ((TransitiveModel.mem_powersetIn hTM).mp hAP).2 hsA
      exact poset.le_trans (hNextSpec r (hSSub hrS) (hSLe r hrS) s hsT w (hYSub hwY) hNext).1
        (hSLe r hrS)
  let imgFam := ZFSet.sep (fun Z => ∃ r ∈ S, ∃ A ∈ TransitiveModel.powersetIn M T,
    IsBestAnti r A ∧ ∀ w ∈ poset.P, w ∈ Z ↔ ∃ s ∈ A, IsBestNext r s w)
    (TransitiveModel.powersetIn M poset.P)
  have hImgM : imgFam ∈ M := by
    have hD : Definable1 M (fun Z => ∃ r ∈ S, ∃ A ∈ TransitiveModel.powersetIn M T,
        IsBestAnti r A ∧ ∀ w ∈ poset.P, w ∈ Z ↔ ∃ s ∈ A, IsBestNext r s w) :=
      (DefinablePred.bex_const hTrans hSM (DefinablePred.bex_const hTrans hPT
        ((hAntiDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
          (DefinablePred.ball_const hTrans poset.P_mem
            ((Delta0Pred.mem hNe 0 3).toDefinable.iff
              (DefinablePred.bex hTrans 1
                (hNextDef.reindex (fun | 0 => 3 | 1 => 0 | 2 => 1 | n => n)))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD hPP
  have hZrMem : ∀ r ∈ S, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
      ZFSet.sep (fun w => ∃ s ∈ A, IsBestNext r s w) poset.P ∈ imgFam := by
    intro r hrS A hAP hBest
    have hAM := ((TransitiveModel.mem_powersetIn hTM).mp hAP).1
    have hZrM : ZFSet.sep (fun w => ∃ s ∈ A, IsBestNext r s w) poset.P ∈ M := by
      have hD : Definable1 M (fun w => ∃ s ∈ A, IsBestNext r s w) :=
        (DefinablePred.bex_const hTrans hAM
          ((hNextDef.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).spec
            (hTrans hSM hrS))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD poset.P_mem
    exact ZFSet.mem_sep.mpr
      ⟨(TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨hZrM, ZFSet.sep_subset⟩,
        r, hrS, A, hAP, hBest, fun w hw => by simp only [ZFSet.mem_sep, hw, true_and]⟩
  have hImgSurj : HasSurjectionIn M S imgFam := by
    let g := ZFSet.sep (fun pr => ∃ r ∈ S, ∃ Z ∈ imgFam, pr = ZFSet.pair r Z ∧
      ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
        ∀ w ∈ poset.P, w ∈ Z ↔ ∃ s ∈ A, IsBestNext r s w) (ZFSet.prod S imgFam)
    have hgM : g ∈ M := by
      have hD : Definable1 M (fun pr => ∃ r ∈ S, ∃ Z ∈ imgFam, pr = ZFSet.pair r Z ∧
          ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
            ∀ w ∈ poset.P, w ∈ Z ↔ ∃ s ∈ A, IsBestNext r s w) :=
        (DefinablePred.bex_const hTrans hSM (DefinablePred.bex_const hTrans hImgM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (DefinablePred.bex_const hTrans hPT
              ((hAntiDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
                (DefinablePred.ball_const hTrans poset.P_mem
                  ((Delta0Pred.mem hNe 0 2).toDefinable.iff
                    (DefinablePred.bex hTrans 1
                      (hNextDef.reindex
                        (fun | 0 => 4 | 1 => 0 | 2 => 1 | n => n)))))))))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hSM hImgM)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun r hrS => ?_⟩, fun Z hZ => ?_⟩
    · obtain ⟨A, hAP, hBest, hUniq, _, _⟩ := hAntiSpec r (hSSub hrS) (hSLe r hrS)
      let Zr := ZFSet.sep (fun w => ∃ s ∈ A, IsBestNext r s w) poset.P
      have hZrImg : Zr ∈ imgFam := hZrMem r hrS A hAP hBest
      refine ⟨Zr, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrS, hZrImg⟩, r, hrS, Zr, hZrImg,
        rfl, A, hAP, hBest, fun w hw => by simp [Zr, hw]⟩, fun Z' hZ' => ?_⟩
      obtain ⟨_, _, _, Z'', hZ''Img, hEq, A', hA'P, hBest', hIff'⟩ := ZFSet.mem_sep.mp hZ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hA'Eq : A' = A := hUniq A' hA'P hBest'
      subst hA'Eq
      have hZ''Sub := ((TransitiveModel.mem_powersetIn poset.P_mem).mp
        (ZFSet.mem_sep.mp hZ''Img).1).2
      ext w; rw [ZFSet.mem_sep]
      exact ⟨fun hw => ⟨hZ''Sub hw, (hIff' w (hZ''Sub hw)).mp hw⟩,
        fun ⟨hwP, hEx⟩ => (hIff' w hwP).mpr hEx⟩
    · obtain ⟨_, r, hrS, A, hAP, hBest, hIff⟩ := ZFSet.mem_sep.mp hZ
      exact ⟨r, hrS, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hrS, hZ⟩, r, hrS, Z, hZ, rfl, A, hAP, hBest, hIff⟩⟩
  have hImgCnt : IsCountableIn M imgFam := isCountableIn_of_hasSurjectionIn hImgM hSM hImgSurj hSCnt
  have hEachCnt : ∀ Z ∈ imgFam, IsCountableIn M Z := by
    intro Z hZ
    obtain ⟨hZP, r, hrS, A, hAP, hBest, hIff⟩ := ZFSet.mem_sep.mp hZ
    obtain ⟨hZM, hZSub⟩ := (TransitiveModel.mem_powersetIn poset.P_mem).mp hZP
    obtain ⟨hAM, hASub⟩ := (TransitiveModel.mem_powersetIn hTM).mp hAP
    obtain ⟨A₀, hA₀P, _, hUniq₀, hA₀Cnt, hExNext₀⟩ := hAntiSpec r (hSSub hrS) (hSLe r hrS)
    have hAEq : A = A₀ := hUniq₀ A hAP hBest
    subst hAEq
    let fn := ZFSet.sep (fun pr => ∃ s ∈ A, ∃ w ∈ Z, pr = ZFSet.pair s w ∧ IsBestNext r s w)
      (ZFSet.prod A Z)
    have hfnM : fn ∈ M := by
      have hD : Definable1 M (fun pr => ∃ s ∈ A, ∃ w ∈ Z, pr = ZFSet.pair s w ∧
          IsBestNext r s w) :=
        (DefinablePred.bex_const hTrans hAM (DefinablePred.bex_const hTrans hZM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            ((hNextDef.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n)).spec
              (hTrans hSM hrS))))).of_iff fun _ _ => by
              simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hAM hZM)
    refine isCountableIn_of_hasSurjectionIn hZM hAM ⟨fn, hfnM, ⟨ZFSet.sep_subset, fun s hsA => ?_⟩,
      fun w hwZ => ?_⟩ hA₀Cnt
    · obtain ⟨w, hwP, hwN⟩ := hExNext₀ s hsA
      have hwZ : w ∈ Z := (hIff w hwP).mpr ⟨s, hsA, hwN⟩
      refine ⟨w, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsA, hwZ⟩, s, hsA, w, hwZ, rfl, hwN⟩,
        fun w' hw' => ?_⟩
      obtain ⟨_, _, _, w'', hw''Z, hEq, hw''N⟩ := ZFSet.mem_sep.mp hw'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact (hNextSpec r (hSSub hrS) (hSLe r hrS) s (hASub hsA) w hwP hwN).2 w' (hZSub hw''Z) hw''N
    · obtain ⟨s, hsA, hwN⟩ := (hIff w (hZSub hwZ)).mp hwZ
      exact ⟨s, hsA, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hsA, hwZ⟩, s, hsA, w, hwZ, rfl, hwN⟩⟩
  have hUnionCnt : IsCountableIn M (ZFSet.sUnion imgFam) :=
    isCountableIn_sUnion_of_isCountableIn hImgM hImgCnt hEachCnt
  have hYSubU : Y ⊆ S ∪ ZFSet.sUnion imgFam := by
    intro w hwY
    rcases (hSt w (hYSub hwY)).mp hwY with hwS | ⟨r, hrS, A, hAP, hBest, s, hsA, hNext⟩
    · exact ZFSet.mem_union.mpr (Or.inl hwS)
    · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr
        ⟨ZFSet.sep (fun w' => ∃ s' ∈ A, IsBestNext r s' w') poset.P,
          hZrMem r hrS A hAP hBest, ZFSet.mem_sep.mpr ⟨hYSub hwY, s, hsA, hNext⟩⟩))
  have hSU := TransitiveModel.union_mem hSM (TransitiveModel.sUnion_mem hImgM)
  have hSUCnt : IsCountableIn M (S ∪ ZFSet.sUnion imgFam) := by
    have hPairM := TransitiveModel.upair_mem hSM (TransitiveModel.sUnion_mem hImgM)
    have hEq : S ∪ ZFSet.sUnion imgFam = ZFSet.sUnion {S, ZFSet.sUnion imgFam} := by
      ext x; simp only [ZFSet.mem_union, ZFSet.mem_sUnion, ZFSet.sUnion_pair]
    rw [hEq]
    have hSingM := TransitiveModel.singleton_mem (TransitiveModel.sUnion_mem hImgM)
    refine isCountableIn_sUnion_of_isCountableIn hPairM
      (isCountableIn_of_isFiniteIn hPairM (isFiniteIn_insert hSM hSingM
        (isFiniteIn_insert (TransitiveModel.sUnion_mem hImgM) (TransitiveModel.empty_mem M)
          isFiniteIn_empty))) fun Z hZ => ?_
    rcases ZFSet.mem_pair.mp hZ with rfl | rfl <;> assumption
  exact ⟨isCountableIn_of_subset hYM hSU hYSubU hSUCnt, hYLe⟩

private theorem b2_souslin_countable_closure (poset : ForcingPoset M)
    {T p₀ p : ZFSet.{u}} (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T)
    (hpP : p ∈ poset.P) (hpp₀ : poset.Le p p₀)
    {IsBestAnti : ZFSet.{u} → ZFSet.{u} → Prop}
    {IsBestNext : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hAntiDef : Definable2 M IsBestAnti) (hNextDef : Definable3 M IsBestNext)
    (hAntiSpec : ∀ r ∈ poset.P, poset.Le r p₀ →
      ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
        (∀ A' ∈ TransitiveModel.powersetIn M T, IsBestAnti r A' → A' = A) ∧
        IsCountableIn M A ∧ (∀ s ∈ A, ∃ r' ∈ poset.P, IsBestNext r s r'))
    (hNextSpec : ∀ r ∈ poset.P, poset.Le r p₀ → ∀ s ∈ T, ∀ r' ∈ poset.P,
      IsBestNext r s r' → poset.Le r' r ∧
        ∀ r'' ∈ poset.P, IsBestNext r s r'' → r'' = r') :
    ∃ R ∈ M, R ⊆ poset.P ∧ p ∈ R ∧ (∀ r ∈ R, poset.Le r p₀) ∧
      (∀ r ∈ R, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
        ∀ s ∈ A, ∀ r' ∈ poset.P, IsBestNext r s r' → r' ∈ R) ∧
      ∃ α ∈ aleph1In M, ∀ r ∈ R, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
        ∀ s ∈ A, dom s ∈ α := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPP := TransitiveModel.powersetIn_mem poset.P_mem
  have hPT := TransitiveModel.powersetIn_mem hTM
  let StepR (_ prev Y : ZFSet.{u}) : Prop :=
    ∀ w ∈ poset.P, w ∈ Y ↔ (w ∈ prev ∨ ∃ r ∈ prev, ∃ A ∈ TransitiveModel.powersetIn M T,
      IsBestAnti r A ∧ ∃ s ∈ A, IsBestNext r s w)
  have hStepRDef : Definable3 M StepR := by
    have hP : DefinablePred M (fun ρ =>
        ∀ w ∈ poset.P, w ∈ ρ 2 ↔ (w ∈ ρ 1 ∨ ∃ r ∈ ρ 1, ∃ A ∈ TransitiveModel.powersetIn M T,
          IsBestAnti r A ∧ ∃ s ∈ A, IsBestNext r s w)) :=
      DefinablePred.ball_const hTrans poset.P_mem
        ((Delta0Pred.mem hNe 0 3).toDefinable.iff
          ((Delta0Pred.mem hNe 0 2).toDefinable.or
            (DefinablePred.bex hTrans 2
              (DefinablePred.bex_const hTrans hPT
                ((hAntiDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                  (DefinablePred.bex hTrans 0
                    (hNextDef.reindex (fun | 0 => 2 | 1 => 0 | 2 => 3 | n => n))))))))
    exact hP.of_iff fun _ _ => by simp only [StepR]
  have hStepREx : ∀ n ∈ ZFSet.omega.{u}, ∀ prev ∈ TransitiveModel.powersetIn M poset.P,
      ∃ Y ∈ TransitiveModel.powersetIn M poset.P, StepR n prev Y := by
    intro _ _ prev hprevP
    have hprevM : prev ∈ M := ((TransitiveModel.mem_powersetIn poset.P_mem).mp hprevP).1
    let Y := ZFSet.sep (fun w => w ∈ prev ∨ ∃ r ∈ prev, ∃ A ∈ TransitiveModel.powersetIn M T,
      IsBestAnti r A ∧ ∃ s ∈ A, IsBestNext r s w) poset.P
    have hYM : Y ∈ M := by
      have hD : Definable1 M (fun w => w ∈ prev ∨ ∃ r ∈ prev,
          ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧ ∃ s ∈ A, IsBestNext r s w) :=
        ((Delta0Pred.mem_const hprevM 0).toDefinable.or
          (DefinablePred.bex_const hTrans hprevM
            (DefinablePred.bex_const hTrans hPT
              ((hAntiDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                (DefinablePred.bex hTrans 0
                  (hNextDef.reindex (fun | 0 => 2 | 1 => 0 | 2 => 3 | n => n))))))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD poset.P_mem
    refine ⟨Y, (TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨hYM, ZFSet.sep_subset⟩,
      fun w hw => by simp only [ZFSet.mem_sep, hw, true_and, Y]⟩
  have hpSingP : ({p} : ZFSet.{u}) ∈ TransitiveModel.powersetIn M poset.P :=
    (TransitiveModel.mem_powersetIn poset.P_mem).mpr
      ⟨TransitiveModel.singleton_mem (hTrans poset.P_mem hpP),
        fun z hz => (ZFSet.mem_singleton.mp hz) ▸ hpP⟩
  obtain ⟨RSeq, hRSeqFuns, hRSeq0, hRSeqStep⟩ :=
    exists_omega_chain_of_step hPP hpSingP hStepRDef hStepREx
  obtain ⟨hRSeqM, hRSeqFunc⟩ := (TransitiveModel.mem_funsIn hW hPP).mp hRSeqFuns
  have hRnProps : ∀ n : ℕ, IsCountableIn M (apply RSeq (zfNat.{u} n)) ∧
      ∀ r ∈ apply RSeq (zfNat.{u} n), poset.Le r p₀ := by
    intro n; induction n with
    | zero =>
      have h0 : apply RSeq (zfNat.{u} 0) = {p} := hRSeq0
      rw [h0]
      exact ⟨isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem (hTrans poset.P_mem hpP))
          (isFiniteIn_insert (hTrans poset.P_mem hpP)
            (TransitiveModel.empty_mem M) isFiniteIn_empty),
        fun r hr => (ZFSet.mem_singleton.mp hr) ▸ hpp₀⟩
    | succ n ih =>
      exact b2_souslin_closure_step_cnt poset hTM hAntiDef hNextDef hAntiSpec hNextSpec
        (apply_mem_codomain hRSeqFunc (zfNat_mem_omega n)) ih.1 ih.2
        (apply_mem_codomain hRSeqFunc (zfNat_mem_omega (n + 1))) (hRSeqStep n)
  let R := ZFSet.sUnion (ran RSeq)
  have hRM : R ∈ M := TransitiveModel.sUnion_mem (ran_mem hRSeqM)
  have hRanCnt : IsCountableIn M (ran RSeq) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hRSeqM) hW
      ⟨RSeq, hRSeqM, ⟨fun z hz => by
        obtain ⟨n, hn, S, _, rfl⟩ := ZFSet.mem_prod.mp (hRSeqFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩, hRSeqFunc.2⟩,
        fun S hS => let ⟨n, hnS⟩ := mem_ran.mp hS
          ⟨n, (ZFSet.pair_mem_prod.mp (hRSeqFunc.1 hnS)).1, hnS⟩⟩ isCountableIn_omega
  have hRCnt : IsCountableIn M R :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hRSeqM) hRanCnt fun S hS => by
      obtain ⟨nW, hnS⟩ := mem_ran.mp hS
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hRSeqFunc.1 hnS)).1
      rw [← apply_eq_of_mem (isFunction_of_isFunc hRSeqFunc) hnS]; exact (hRnProps n).1
  have hRSub : R ⊆ poset.P := fun r hr => by
    obtain ⟨S, hSR, hrS⟩ := ZFSet.mem_sUnion.mp hr
    obtain ⟨n, hnS⟩ := mem_ran.mp hSR
    exact ((TransitiveModel.mem_powersetIn poset.P_mem).mp
      (ZFSet.pair_mem_prod.mp (hRSeqFunc.1 hnS)).2).2 hrS
  have hpR : p ∈ R := ZFSet.mem_sUnion.mpr ⟨apply RSeq ∅, mem_ran.mpr ⟨∅,
    pair_apply_mem (isFunction_of_isFunc hRSeqFunc)
      (by rw [dom_eq_of_isFunc hRSeqFunc]; exact ZFSet.omega_zero)⟩,
    hRSeq0 ▸ ZFSet.mem_singleton.mpr rfl⟩
  have hRLe : ∀ r ∈ R, poset.Le r p₀ := fun r hr => by
    obtain ⟨S, hSR, hrS⟩ := ZFSet.mem_sUnion.mp hr
    obtain ⟨nW, hnS⟩ := mem_ran.mp hSR
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hRSeqFunc.1 hnS)).1
    rw [← apply_eq_of_mem (isFunction_of_isFunc hRSeqFunc) hnS] at hrS
    exact (hRnProps n).2 r hrS
  have hRClosed : ∀ r ∈ R, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
      ∀ s ∈ A, ∀ r' ∈ poset.P, IsBestNext r s r' → r' ∈ R := by
    intro r hrR A hAP hBest s hsA r' hr'P hNext
    obtain ⟨S, hSR, hrS⟩ := ZFSet.mem_sUnion.mp hrR
    obtain ⟨nW, hnS⟩ := mem_ran.mp hSR
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hRSeqFunc.1 hnS)).1
    rw [← apply_eq_of_mem (isFunction_of_isFunc hRSeqFunc) hnS] at hrS
    have hr'Next : r' ∈ apply RSeq (zfNat (n + 1)) :=
      (hRSeqStep n r' hr'P).mpr (Or.inr ⟨r, hrS, A, hAP, hBest, s, hsA, hNext⟩)
    exact ZFSet.mem_sUnion.mpr ⟨apply RSeq (zfNat (n + 1)), mem_ran.mpr ⟨zfNat (n + 1),
      pair_apply_mem (isFunction_of_isFunc hRSeqFunc)
        (by rw [dom_eq_of_isFunc hRSeqFunc]; exact zfNat_mem_omega (n + 1))⟩, hr'Next⟩
  -- Collect all `A(r)` for `r ∈ R`, show their union is countable, and bound their domains in `ω₁`.
  let antiFam := ZFSet.sep (fun A => ∃ r ∈ R, IsBestAnti r A) (TransitiveModel.powersetIn M T)
  have hAFamM : antiFam ∈ M := by
    have hD : Definable1 M (fun A => ∃ r ∈ R, IsBestAnti r A) :=
      (DefinablePred.bex_const hTrans hRM
        (hAntiDef.reindex (fun | 0 => 0 | 1 => 1 | n => n))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD hPT
  have hAFamCnt : IsCountableIn M antiFam := by
    let g := ZFSet.sep (fun pr => ∃ r ∈ R, ∃ A ∈ antiFam, pr = ZFSet.pair r A ∧ IsBestAnti r A)
      (ZFSet.prod R antiFam)
    have hgM : g ∈ M := by
      have hD : Definable1 M (fun pr => ∃ r ∈ R, ∃ A ∈ antiFam,
          pr = ZFSet.pair r A ∧ IsBestAnti r A) :=
        (DefinablePred.bex_const hTrans hRM (DefinablePred.bex_const hTrans hAFamM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (hAntiDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hRM hAFamM)
    refine isCountableIn_of_hasSurjectionIn hAFamM hRM ⟨g, hgM, ⟨ZFSet.sep_subset, fun r hrR => ?_⟩,
      fun A hA => ?_⟩ hRCnt
    · obtain ⟨A, hAP, hBest, hUniq, _, _⟩ := hAntiSpec r (hRSub hrR) (hRLe r hrR)
      have hAF : A ∈ antiFam := ZFSet.mem_sep.mpr ⟨hAP, r, hrR, hBest⟩
      refine ⟨A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrR, hAF⟩, r, hrR, A, hAF, rfl,
        hBest⟩, fun A' hA' => ?_⟩
      obtain ⟨_, _, _, A'', hA''F, hEq, hBest'⟩ := ZFSet.mem_sep.mp hA'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact hUniq A' (ZFSet.mem_sep.mp hA''F).1 hBest'
    · obtain ⟨_, r, hrR, hBest⟩ := ZFSet.mem_sep.mp hA
      exact ⟨r, hrR, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrR, hA⟩, r, hrR, A, hA, rfl,
        hBest⟩⟩
  let allNodes := ZFSet.sUnion antiFam
  have hNodesM : allNodes ∈ M := TransitiveModel.sUnion_mem hAFamM
  have hNodesCnt : IsCountableIn M allNodes :=
    isCountableIn_sUnion_of_isCountableIn hAFamM hAFamCnt fun A hA => by
      obtain ⟨hAP, r, hrR, hBest⟩ := ZFSet.mem_sep.mp hA
      obtain ⟨A₀, _, _, hUniq, hA₀Cnt, _⟩ := hAntiSpec r (hRSub hrR) (hRLe r hrR)
      rw [hUniq A hAP hBest]; exact hA₀Cnt
  let doms := ZFSet.sep (fun β => ∃ s ∈ allNodes, β = dom s) (aleph1In M)
  have hDomsM : doms ∈ M := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex_const hTrans hNodesM (Delta0Pred.isDom hTrans hNe 0 1)).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]) aleph1In_mem
  have hDomsCnt : IsCountableIn M doms := by
    let g := ZFSet.sep (fun pr => ∃ s ∈ allNodes, ∃ β ∈ doms, pr = ZFSet.pair s β ∧ β = dom s)
      (ZFSet.prod allNodes doms)
    have hgM : g ∈ M := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans hNodesM (Delta0Pred.bex_const hTrans hDomsM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.isDom hTrans hNe 1 0)))).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem hNodesM hDomsM)
    refine isCountableIn_of_hasSurjectionIn hDomsM hNodesM
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun s hs => ?_⟩, fun β hβ => ?_⟩ hNodesCnt
    · obtain ⟨A, hAF, hsA⟩ := ZFSet.mem_sUnion.mp hs
      have hsT := ((TransitiveModel.mem_powersetIn hTM).mp (ZFSet.mem_sep.mp hAF).1).2 hsA
      obtain ⟨γ, hγ1, hsF⟩ := hT.1 s hsT
      have hDom1 : dom s ∈ aleph1In M := (dom_eq_of_isFunc hsF) ▸ hγ1
      have hDomD : dom s ∈ doms := ZFSet.mem_sep.mpr ⟨hDom1, s, hs, rfl⟩
      refine ⟨dom s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hDomD⟩, s, hs, dom s, hDomD,
        rfl, rfl⟩, fun β hβ => ?_⟩
      obtain ⟨_, _, _, β', _, hEq, hDom⟩ := ZFSet.mem_sep.mp hβ
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hDom
    · obtain ⟨_, s, hs, hEq⟩ := ZFSet.mem_sep.mp hβ
      exact ⟨s, hs, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hβ⟩, s, hs, β, hβ, rfl, hEq⟩⟩
  obtain ⟨α, hα1, hαBound⟩ := exists_bound_of_isCountableIn_aleph1 hDomsM ZFSet.sep_subset hDomsCnt
  refine ⟨R, hRM, hRSub, hpR, hRLe, hRClosed, α, hα1, fun r hrR A hAP hBest s hsA => ?_⟩
  have hsN : s ∈ allNodes := ZFSet.mem_sUnion.mpr ⟨A, ZFSet.mem_sep.mpr ⟨hAP, r, hrR, hBest⟩, hsA⟩
  obtain ⟨γ, hγ1, hsF⟩ := hT.1 s (((TransitiveModel.mem_powersetIn hTM).mp hAP).2 hsA)
  exact hαBound (dom s) (ZFSet.mem_sep.mpr ⟨(dom_eq_of_isFunc hsF) ▸ hγ1, s, hsN, rfl⟩)

private theorem b2_souslin_chain_bound (poset : ForcingPoset M)
    (hClosed : IsCountablyClosedIn M poset) {T τ R p α : ZFSet.{u}}
    (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T)
    (hRM : R ∈ M) (hRSub : R ⊆ poset.P) (hpR : p ∈ R) (hα1 : α ∈ aleph1In M)
    {IsBestAnti : ZFSet.{u} → ZFSet.{u} → Prop}
    {IsBestNext : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hAntiDef : Definable2 M IsBestAnti) (hNextDef : Definable3 M IsBestNext)
    (hRClosed : ∀ r ∈ R, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
      ∀ s ∈ A, ∀ r' ∈ poset.P, IsBestNext r s r' → r' ∈ R)
    (hαAbove : ∀ r ∈ R, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
      ∀ s ∈ A, dom s ∈ α)
    (hAntiAt : ∀ r ∈ R, ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
      (∀ x ∈ T, ∃ s ∈ A, x ⊆ s ∨ s ⊆ x) ∧ (∀ s ∈ A, ∃ r' ∈ poset.P, IsBestNext r s r'))
    (hNextLe : ∀ r s r', IsBestNext r s r' →
      poset.Le r' r ∧ ∃ y ∈ T, y ⊆ s ∧ ForcesMem poset r' (check poset.one y) τ) :
    ∃ q ∈ poset.P, poset.Le q p ∧
      ∀ t ∈ T, dom t = α → ∃ y ∈ T, y ⊆ t ∧ ForcesMem poset q (check poset.one y) τ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPT := TransitiveModel.powersetIn_mem hTM
  obtain ⟨hLM, ⟨t₀, ht₀L⟩, hLCnt, _, _⟩ := b2_souslin_level_and_below hTM hT hα1
  let L := ZFSet.sep (fun t => dom t = α) T
  obtain ⟨enum, hEnumFuns, hEnumRan⟩ :=
    exists_funsIn_ran_eq_of_isCountableIn hLM hLM (fun _ h => h) hLCnt ht₀L
  obtain ⟨hEnumM, hEnumFunc⟩ := (TransitiveModel.mem_funsIn hW hLM).mp hEnumFuns
  let StepChain (k prev nxt : ZFSet.{u}) : Prop :=
    ∃ t ∈ L, ZFSet.pair k t ∈ enum ∧ ∃ A ∈ TransitiveModel.powersetIn M T,
      IsBestAnti prev A ∧ ∃ s ∈ A, s ⊆ t ∧ IsBestNext prev s nxt
  have hStepChainDef : Definable3 M StepChain :=
    (DefinablePred.bex_const hTrans hLM
      ((Delta0Pred.pair_mem_const hTrans hNe hEnumM 1 0).toDefinable.and
        (DefinablePred.bex_const hTrans hPT
          ((hAntiDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).and
            (DefinablePred.bex hTrans 0
              ((Delta0Pred.subset hTrans hNe 0 2).toDefinable.and
                (hNextDef.reindex (fun | 0 => 4 | 1 => 0 | 2 => 5 | n => n)))))))).of_iff
      fun _ _ => by simp only [StepChain, L, Function.comp_apply, envCons_zero, envCons_succ]
  have hStepChainEx : ∀ k ∈ ZFSet.omega.{u}, ∀ prev ∈ R, ∃ nxt ∈ R, StepChain k prev nxt := by
    intro k hkW prev hprevR
    have hkDom : k ∈ dom enum := by rw [dom_eq_of_isFunc hEnumFunc]; exact hkW
    let t := apply enum k
    have htL : t ∈ L := apply_mem_codomain hEnumFunc hkW
    have htT : t ∈ T := (ZFSet.mem_sep.mp htL).1
    have htDom : dom t = α := (ZFSet.mem_sep.mp htL).2
    obtain ⟨A, hAP, hBest, hMax, hExNext⟩ := hAntiAt prev hprevR
    obtain ⟨s, hsA, hComp⟩ := hMax t htT
    have hst : s ⊆ t := by
      rcases hComp with hts | hst
      · exfalso
        have hsDomα : dom s ∈ α := hαAbove prev hprevR A hAP hBest s hsA
        have hSubDom : dom t ⊆ dom s := fun x hx =>
          let ⟨y, hxy⟩ := mem_dom.mp hx; mem_dom.mpr ⟨y, hts hxy⟩
        exact ZFSet.mem_irrefl (dom s) (hSubDom (htDom.symm ▸ hsDomα))
      · exact hst
    obtain ⟨nxt, hnxtP, hnxtBest⟩ := hExNext s hsA
    exact ⟨nxt, hRClosed prev hprevR A hAP hBest s hsA nxt hnxtP hnxtBest,
      t, htL, pair_apply_mem (isFunction_of_isFunc hEnumFunc) hkDom, A, hAP, hBest, s, hsA, hst,
      hnxtBest⟩
  obtain ⟨rSeq, hrSeqFuns, hrSeq0, hrSeqStep⟩ :=
    exists_omega_chain_of_step hRM hpR hStepChainDef hStepChainEx
  obtain ⟨hrSeqM, hrSeqFunc⟩ := (TransitiveModel.mem_funsIn hW hRM).mp hrSeqFuns
  have hrSeqPFunc : ZFSet.IsFunc ZFSet.omega.{u} poset.P rSeq :=
    ⟨fun z hz => by
      obtain ⟨k, hk, r, hr, rfl⟩ := ZFSet.mem_prod.mp (hrSeqFunc.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hk, hRSub hr⟩, hrSeqFunc.2⟩
  obtain ⟨q, hqP, hqLe⟩ := hClosed rSeq ((TransitiveModel.mem_funsIn hW poset.P_mem).mpr
    ⟨hrSeqM, hrSeqPFunc⟩) fun k hkW => by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkW
      obtain ⟨_, _, _, _, _, _, s, _, _, hBestN⟩ := hrSeqStep n
      exact (hNextLe _ s _ hBestN).1
  refine ⟨q, hqP, hrSeq0 ▸ hqLe ∅ ZFSet.omega_zero, fun t htT htDom => ?_⟩
  have htRan : t ∈ ran enum := by rw [hEnumRan]; exact ZFSet.mem_sep.mpr ⟨htT, htDom⟩
  obtain ⟨kW, hkt⟩ := mem_ran.mp htRan
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hEnumFunc.1 hkt)).1
  obtain ⟨t', _, hkt', _, _, _, s, _, hst', hBestN⟩ := hrSeqStep k
  have htEq : t' = t := (isFunction_of_isFunc hEnumFunc).2 (zfNat k) t' t hkt' hkt
  subst htEq
  obtain ⟨y, hyT, hys, hyF⟩ := (hNextLe _ s _ hBestN).2
  exact ⟨y, hyT, fun z hz => hst' (hys hz),
    ForcesMem.mono hyF (hqLe (zfNat (k + 1)) (zfNat_mem_omega (k + 1)))⟩

/-- Suppose that, by conditions below `p₀`, every node of `T` has an extension above some `y ∈ T`
which is forced into the set named by `τ`. Then every `p ≤ p₀` has an extension `q` for which there
is a level `α ∈ ω₁` such that every node of level `α` extends some `y` which `q` forces into this
set. -/
private theorem b2_countablyClosed_souslin_dense_step (poset : ForcingPoset M)
    (hClosed : IsCountablyClosedIn M poset) {T τ p₀ p : ZFSet.{u}}
    (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T) (hτM : τ ∈ M)
    (hpP : p ∈ poset.P) (hpp₀ : poset.Le p p₀)
    (hDenseE : ∀ r ∈ poset.P, poset.Le r p₀ → ∀ x ∈ T,
      ∃ s ∈ T, x ⊆ s ∧ ∃ r' ∈ poset.P, poset.Le r' r ∧
        ∃ y ∈ T, y ⊆ s ∧ ForcesMem poset r' (check poset.one y) τ) :
    ∃ q ∈ poset.P, poset.Le q p ∧ ∃ α ∈ aleph1In M,
      ∀ t ∈ T, dom t = α → ∃ y ∈ T, y ⊆ t ∧ ForcesMem poset q (check poset.one y) τ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPT := TransitiveModel.powersetIn_mem hTM
  have hFM := b2_definable2_forcesCheckMem poset hτM
  obtain ⟨γP, hγPM, hγPOrd, eP, hePM, hePBij⟩ := exists_hasBijectionIn_ordinal poset.P_mem
  obtain ⟨γPT, hγPTM, hγPTOrd, ePT, hePTM, hePTBij⟩ := exists_hasBijectionIn_ordinal hPT
  -- Define canonical definable selectors `IsBestAnti` and `IsBestNext`.
  let GoodNext (r s r' : ZFSet.{u}) : Prop :=
    r' ∈ poset.P ∧ poset.Le r' r ∧ ∃ y ∈ T, y ⊆ s ∧ ForcesMem poset r' (check poset.one y) τ
  have hGoodNextDef : Definable3 M GoodNext :=
    ((Delta0Pred.mem_const poset.P_mem 2).toDefinable.and
      ((poset.delta0_le 2 0).toDefinable.and
        (DefinablePred.bex_const hTrans hTM
          ((Delta0Pred.subset hTrans hNe 0 2).toDefinable.and
            (hFM.reindex (fun | 0 => 3 | 1 => 0 | n => n)))))).of_iff fun _ _ => by
      simp only [GoodNext, Function.comp_apply, envCons_zero, envCons_succ]
  let IsBestNext (r s r' : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γP, ZFSet.pair ξ r' ∈ eP ∧ GoodNext r s r' ∧
      ∀ η ∈ ξ, ∀ r'' ∈ poset.P, ZFSet.pair η r'' ∈ eP → ¬ GoodNext r s r''
  have hNextDef : Definable3 M IsBestNext :=
    (DefinablePred.bex_const hTrans hγPM
      ((Delta0Pred.pair_mem_const hTrans hNe hePM 0 3).toDefinable.and
        ((hGoodNextDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | n => n)).and
          (DefinablePred.ball hTrans 0
            (DefinablePred.ball_const hTrans poset.P_mem
              ((Delta0Pred.pair_mem_const hTrans hNe hePM 1 0).toDefinable.imp
                (hGoodNextDef.reindex
                  (fun | 0 => 3 | 1 => 4 | 2 => 0 | n => n)).not)))))).of_iff fun _ _ => by
      simp only [IsBestNext, Function.comp_apply, envCons_zero, envCons_succ]
  let GoodAnti (r A : ZFSet.{u}) : Prop :=
    A ∈ TransitiveModel.powersetIn M T ∧
    (∀ s ∈ A, ∃ r' ∈ poset.P, GoodNext r s r') ∧
    (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t)) ∧
    (∀ x ∈ T, ∃ s ∈ A, x ⊆ s ∨ s ⊆ x)
  have hGoodAntiDef : Definable2 M GoodAnti :=
    ((Delta0Pred.mem_const hPT 1).toDefinable.and
      ((DefinablePred.ball hTrans 1
        (DefinablePred.bex_const hTrans poset.P_mem
          (hGoodNextDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)))).and
        ((Delta0Pred.ball hTrans 1 (Delta0Pred.ball hTrans 2
          ((Delta0Pred.eq hNe 1 0).not.imp (Delta0Pred.subset hTrans hNe 1 0).not))).toDefinable.and
          (Delta0Pred.ball_const hTrans hTM (Delta0Pred.bex hTrans 2
            ((Delta0Pred.subset hTrans hNe 1 0).or
              (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable))).of_iff fun _ _ => by
      simp only [GoodAnti, Function.comp_apply, envCons_zero, envCons_succ]
  let IsBestAnti (r A : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γPT, ZFSet.pair ξ A ∈ ePT ∧ GoodAnti r A ∧
      ∀ η ∈ ξ, ∀ A' ∈ TransitiveModel.powersetIn M T, ZFSet.pair η A' ∈ ePT → ¬ GoodAnti r A'
  have hAntiDef : Definable2 M IsBestAnti :=
    (DefinablePred.bex_const hTrans hγPTM
      ((Delta0Pred.pair_mem_const hTrans hNe hePTM 0 2).toDefinable.and
        ((hGoodAntiDef.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
          (DefinablePred.ball hTrans 0
            (DefinablePred.ball_const hTrans hPT
              ((Delta0Pred.pair_mem_const hTrans hNe hePTM 1 0).toDefinable.imp
                (hGoodAntiDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not)))))).of_iff
      fun _ _ => by simp only [IsBestAnti, Function.comp_apply, envCons_zero, envCons_succ]
  -- Verify `hNextSpec` and `hAntiSpec`.
  have hExBestNext : ∀ r s, (∃ r' ∈ poset.P, GoodNext r s r') →
      ∃ r' ∈ poset.P, IsBestNext r s r' := by
    intro r s ⟨r₁, hr₁P, hr₁G⟩
    let S : Set Ordinal.{u} :=
      { γ | ∃ ξ ∈ γP, γ = ξ.rank ∧ ∃ r' ∈ poset.P, ZFSet.pair ξ r' ∈ eP ∧ GoodNext r s r' }
    have hSne : S.Nonempty := by
      obtain ⟨ξ, hξ, hξr₁⟩ := hePBij.2.2 r₁ hr₁P
      exact ⟨ξ.rank, ξ, hξ, rfl, r₁, hr₁P, hξr₁, hr₁G⟩
    obtain ⟨ξ₀, hξ₀, hξ₀r, r₀, hr₀P, hξ₀r₀, hr₀G⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    refine ⟨r₀, hr₀P, ξ₀, hξ₀, hξ₀r₀, hr₀G, fun η hη r'' hr''P hηr'' hG'' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hγPOrd.isTransitive _ hξ₀ hη, rfl, r'', hr''P, hηr'', hG''⟩
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)⟩
  have hNextSpec : ∀ r ∈ poset.P, poset.Le r p₀ → ∀ s ∈ T, ∀ r' ∈ poset.P,
      IsBestNext r s r' → poset.Le r' r ∧ ∀ r'' ∈ poset.P, IsBestNext r s r'' → r'' = r' := by
    intro r _ _ s _ r' _ ⟨ξ, hξ, hξr', hG', hMin'⟩
    refine ⟨hG'.2.1, fun r'' hr''P ⟨ξ', hξ', hξ'r'', hG'', hMin''⟩ => ?_⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγPOrd.mem hξ') (hγPOrd.mem hξ) with hlt | rfl | hgt
    · exact (hMin' ξ' hlt r'' hr''P hξ'r'' hG'').elim
    · exact (isFunction_of_isFunc hePBij.1.1).2 ξ' r'' r' hξ'r'' hξr'
    · exact (hMin'' ξ hgt r' hG'.1 hξr' hG').elim
  have hAntiSpec : ∀ r ∈ poset.P, poset.Le r p₀ →
      ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
        (∀ A' ∈ TransitiveModel.powersetIn M T, IsBestAnti r A' → A' = A) ∧
        IsCountableIn M A ∧ (∀ s ∈ A, ∃ r' ∈ poset.P, IsBestNext r s r') := by
    intro r hrP hrp₀
    let Er := ZFSet.sep (fun s => ∃ r' ∈ poset.P, GoodNext r s r') T
    have hErM : Er ∈ M := by
      have hD : Definable1 M (fun s => ∃ r' ∈ poset.P, GoodNext r s r') :=
        (DefinablePred.bex_const hTrans poset.P_mem
          ((hGoodNextDef.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n)).spec
            (hTrans poset.P_mem hrP))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD hTM
    obtain ⟨A₁, hA₁Ant, hA₁Sub, hA₁Max⟩ :=
      exists_max_antichain_in_subset (b2TreePoset M hTM hT) hErM ZFSet.sep_subset
    obtain ⟨hA₁M, hA₁Anti⟩ := (mem_antichainsIn (b2TreePoset M hTM hT)).mp hA₁Ant
    have hA₁Good : GoodAnti r A₁ := by
      refine ⟨(TransitiveModel.mem_powersetIn hTM).mpr
          ⟨hA₁M, fun s hs => ZFSet.sep_subset (hA₁Sub hs)⟩,
        fun s hs => (ZFSet.mem_sep.mp (hA₁Sub hs)).2,
        fun s hs t ht hne hst => hA₁Anti.2 s hs t ht hne
          ((b2TreePoset_compat_iff hTM hT (ZFSet.sep_subset (hA₁Sub hs))
            (ZFSet.sep_subset (hA₁Sub ht))).mpr (Or.inl hst)),
        fun x hxT => ?_⟩
      obtain ⟨s, hsT, hxs, r', hr'P, hr'r, y, hyT, hys, hr'F⟩ := hDenseE r hrP hrp₀ x hxT
      have hsEr : s ∈ Er := ZFSet.mem_sep.mpr ⟨hsT, r', hr'P, hr'P, hr'r, y, hyT, hys, hr'F⟩
      obtain ⟨a, haA₁, hComp⟩ := hA₁Max s hsEr
      have haT := ZFSet.sep_subset (hA₁Sub haA₁)
      rcases (b2TreePoset_compat_iff hTM hT hsT haT).mp hComp with hsa | has
      · exact ⟨a, haA₁, Or.inl (fun z hz => hsa (hxs hz))⟩
      · exact ⟨a, haA₁, (b2TreePoset_compat_iff hTM hT hxT haT).mp
          ⟨s, hsT, (b2TreePoset_le_iff hTM hT).mpr ⟨hsT, hxT, hxs⟩,
            (b2TreePoset_le_iff hTM hT).mpr ⟨hsT, haT, has⟩⟩⟩
    let S : Set Ordinal.{u} :=
      { γ | ∃ ξ ∈ γPT, γ = ξ.rank ∧ ∃ A ∈ TransitiveModel.powersetIn M T,
          ZFSet.pair ξ A ∈ ePT ∧ GoodAnti r A }
    have hSne : S.Nonempty := by
      obtain ⟨ξ, hξ, hξA₁⟩ := hePTBij.2.2 A₁ hA₁Good.1
      exact ⟨ξ.rank, ξ, hξ, rfl, A₁, hA₁Good.1, hξA₁, hA₁Good⟩
    obtain ⟨ξ₀, hξ₀, hξ₀r, A₀, hA₀P, hξ₀A₀, hA₀G⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin₀ : ∀ η ∈ ξ₀, ∀ A' ∈ TransitiveModel.powersetIn M T,
        ZFSet.pair η A' ∈ ePT → ¬ GoodAnti r A' := fun η hη A' hA'P hηA' hG' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hγPTOrd.isTransitive _ hξ₀ hη, rfl, A', hA'P, hηA', hG'⟩
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    have hBest₀ : IsBestAnti r A₀ := ⟨ξ₀, hξ₀, hξ₀A₀, hA₀G, hMin₀⟩
    have hA₀M := ((TransitiveModel.mem_powersetIn hTM).mp hA₀P).1
    have hA₀SubT := ((TransitiveModel.mem_powersetIn hTM).mp hA₀P).2
    refine ⟨A₀, hA₀P, hBest₀, fun A' hA'P ⟨ξ', hξ', hξ'A', hG', hMin'⟩ => ?_,
      hT.2.2.2.2.2 A₀ hA₀M hA₀SubT hA₀G.2.2.1, fun s hsA₀ => hExBestNext r s (hA₀G.2.1 s hsA₀)⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγPTOrd.mem hξ') (hγPTOrd.mem hξ₀) with hlt | rfl | hgt
    · exact (hMin₀ ξ' hlt A' hA'P hξ'A' hG').elim
    · exact (isFunction_of_isFunc hePTBij.1.1).2 ξ' A' A₀ hξ'A' hξ₀A₀
    · exact (hMin' ξ₀ hgt A₀ hA₀P hξ₀A₀ hA₀G).elim
  -- Run the countable closure to get `R` and level `α ∈ ω₁^M`, then descend along `T_α`.
  obtain ⟨R, hRM, hRSub, hpR, hRLe, hRClosed, α, hα1, hαAbove⟩ :=
    b2_souslin_countable_closure poset hTM hT hpP hpp₀ hAntiDef hNextDef hAntiSpec hNextSpec
  obtain ⟨q, hqP, hqp, hqSpec⟩ := b2_souslin_chain_bound poset hClosed hTM hT hRM hRSub hpR hα1
    hAntiDef hNextDef hRClosed hαAbove
    (fun r hrR => by
      obtain ⟨A, hAP, hBest, _, _, hExNext⟩ := hAntiSpec r (hRSub hrR) (hRLe r hrR)
      have ⟨_, _, _, hG, _⟩ := hBest
      exact ⟨A, hAP, hBest, hG.2.2.2, hExNext⟩)
    (fun _ _ _ ⟨_, _, _, hG, _⟩ => ⟨hG.2.1, hG.2.2⟩)
  exact ⟨q, hqP, hqp, α, hα1, hqSpec⟩

private theorem b2_extend_tree_antichain_mg (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {T A : ZFSet.{u}}
    (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    (hAMG : A ∈ (M.extend poset hG).carrier) (hASub : A ⊆ T)
    (hAAnti : ∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t)) :
    ∃ A' ∈ (M.extend poset hG).carrier, A ⊆ A' ∧ A' ⊆ T ∧
      (∀ s ∈ A', ∀ t ∈ A', s ≠ t → ¬ (s ⊆ t)) ∧
      (∀ x ∈ T, ∃ y ∈ A', x ⊆ y ∨ y ⊆ x) := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have hTMG : T ∈ MG := subset_genericExtension poset hG.one_mem hTM
  have h0T : (∅ : ZFSet.{u}) ∈ T := b2_empty_mem_souslinTree (M := M.carrier) hT
  let tpMG : ForcingPoset MG :=
    { P := T,
      le := ZFSet.sep (fun pr => ∃ s ∈ T, ∃ t ∈ T, pr = ZFSet.pair s t ∧ t ⊆ s) (ZFSet.prod T T),
      one := ∅, P_mem := hTMG,
      le_mem := TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.bex_const hTransMG hTMG (Delta0Pred.bex_const hTransMG hTMG
          ((Delta0Pred.isPair hTransMG hNeMG 1 0 2).and
            (Delta0Pred.subset hTransMG hNeMG 0 1)))).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ])
        (TransitiveModel.prod_mem hTMG hTMG),
      one_mem := TransitiveModel.empty_mem MG, one_mem_P := h0T, le_subset := ZFSet.sep_subset,
      le_refl := fun s hs => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hs⟩, s, hs, s, hs, rfl, fun _ h => h⟩,
      le_trans := fun s t u h1 h2 => by
        obtain ⟨_, _, hs, _, _, he1, hsub1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
        obtain ⟨_, _, _, _, hu, he2, hsub2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hu⟩, s, hs, u, hu, rfl,
          fun z hz => hsub1 (hsub2 hz)⟩,
      le_one := fun s hs => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, h0T⟩, s, hs, ∅, h0T, rfl, ZFSet.empty_subset s⟩ }
  have hCompIff : ∀ s ∈ T, ∀ t ∈ T, tpMG.Compat s t ↔ s ⊆ t ∨ t ⊆ s := by
    intro s hs t ht
    have hT_M := hT
    have : TransitiveModel M.carrier := M.model
    rw [← b2TreePoset_compat_iff hTM hT_M hs ht]
    constructor
    · rintro ⟨r, hr, h1, h2⟩
      dsimp only [ForcingPoset.Le, tpMG] at h1 h2
      obtain ⟨_, _, _, _, _, he1, hs1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
      obtain ⟨_, _, _, _, _, he2, hs2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
      exact ⟨r, hr, (b2TreePoset_le_iff hTM hT_M).mpr ⟨hr, hs, hs1⟩,
        (b2TreePoset_le_iff hTM hT_M).mpr ⟨hr, ht, hs2⟩⟩
    · rintro ⟨r, hr, h1, h2⟩
      have h1' : tpMG.Le r s := by
        dsimp only [ForcingPoset.Le, tpMG]
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hs⟩, r, hr, s, hs, rfl,
          ((b2TreePoset_le_iff hTM hT_M).mp h1).2.2⟩
      have h2' : tpMG.Le r t := by
        dsimp only [ForcingPoset.Le, tpMG]
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, ht⟩, r, hr, t, ht, rfl,
          ((b2TreePoset_le_iff hTM hT_M).mp h2).2.2⟩
      exact ⟨r, hr, h1', h2'⟩
  let U := ZFSet.sep (fun s => ∀ a ∈ A, ¬ (a ⊆ s) ∧ ¬ (s ⊆ a)) T
  have hUMG : U ∈ MG := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.ball_const hTransMG hAMG
      ((Delta0Pred.subset hTransMG hNeMG 0 1).not.and
        (Delta0Pred.subset hTransMG hNeMG 1 0).not)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) hTMG
  obtain ⟨B, hBAnt, hBSubU, hBMax⟩ := exists_max_antichain_in_subset tpMG hUMG ZFSet.sep_subset
  obtain ⟨hBMG, hBAnti⟩ := (mem_antichainsIn tpMG).mp hBAnt
  refine ⟨A ∪ B, TransitiveModel.union_mem hAMG hBMG,
    fun x hx => ZFSet.mem_union.mpr (Or.inl hx),
    fun x hx => (ZFSet.mem_union.mp hx).elim (fun h => hASub h)
      (fun h => ZFSet.sep_subset (hBSubU h)),
    fun s hs t ht hne hst => ?_, fun x hxT => ?_⟩
  · rcases ZFSet.mem_union.mp hs with hsA | hsB <;> rcases ZFSet.mem_union.mp ht with htA | htB
    · exact hAAnti s hsA t htA hne hst
    · exact ((ZFSet.mem_sep.mp (hBSubU htB)).2 s hsA).1 hst
    · exact ((ZFSet.mem_sep.mp (hBSubU hsB)).2 t htA).2 hst
    · exact hBAnti.2 s hsB t htB hne ((hCompIff s (ZFSet.sep_subset (hBSubU hsB)) t
        (ZFSet.sep_subset (hBSubU htB))).mpr (Or.inl hst))
  · by_cases hEx : ∃ a ∈ A, x ⊆ a ∨ a ⊆ x
    · obtain ⟨a, haA, hC⟩ := hEx; exact ⟨a, ZFSet.mem_union.mpr (Or.inl haA), hC⟩
    · push Not at hEx
      have hxU : x ∈ U := ZFSet.mem_sep.mpr ⟨hxT, fun a haA => ⟨(hEx a haA).2, (hEx a haA).1⟩⟩
      obtain ⟨b, hbB, hComp⟩ := hBMax x hxU
      exact ⟨b, ZFSet.mem_union.mpr (Or.inr hbB),
        (hCompIff x hxT b (ZFSet.sep_subset (hBSubU hbB))).mp hComp⟩

/-- Every countably closed forcing poset preserves every normal binary Souslin tree `T ∈ M`. -/
theorem countablyClosed_preserves_souslin_tree (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {T : ZFSet.{u}} (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T) :
    IsBinarySouslinTreeIn (M.extend poset hG).carrier T := by
  let MG := (M.extend poset hG).carrier
  have h1Eq : aleph1In MG = aleph1In M.carrier := countablyClosed_aleph1In_eq M poset hClosed hG
  refine ⟨by rw [h1Eq]; exact hT.1, hT.2.1, hT.2.2.1, hT.2.2.2.1, by rw [h1Eq]; exact hT.2.2.2.2.1,
    fun A hAMG hASub hAAnti => ?_⟩
  obtain ⟨A', hA'MG, hAA', hA'Sub, hA'Anti, hA'Max⟩ :=
    b2_extend_tree_antichain_mg M poset hG hTM hT hAMG hASub hAAnti
  obtain ⟨τ, hτM, hτName, rfl⟩ := hA'MG
  -- Express maximality of `val H τ` as a `ZFFormula` and apply `truth_lemma`.
  let φMax : ZFFormula :=
    (ZFFormula.subset 1 0).and
      ((ZFFormula.ball 1 (ZFFormula.ball 2
        ((ZFFormula.not (.eq 1 0)).imp (.not (ZFFormula.subset 1 0))))).and
       (ZFFormula.ball 0 (ZFFormula.bex 2
        ((ZFFormula.subset 1 0).or (ZFFormula.subset 0 1)))))
  let ρMax : ℕ → ZFSet.{u} := envCons (check poset.one T) (envCons τ (fun _ => ∅))
  have hρM : ∀ i, ρMax i ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    exact fun
      | 0 => check_mem poset.one_mem hTM
      | 1 => hτM
      | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρMax i) := fun
    | 0 => isName_check poset.one_mem_P T | 1 => hτName | _ + 2 => isName_empty poset.P
  have hRealMax : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φMax (val H ∘ ρMax) ↔
        val H τ ⊆ T ∧ (∀ s ∈ val H τ, ∀ t ∈ val H τ, s ≠ t → ¬ (s ⊆ t)) ∧
        (∀ x ∈ T, ∃ y ∈ val H τ, x ⊆ y ∨ y ⊆ x)) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have hTH : T ∈ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem hTM
    have hτH : val H τ ∈ genericExtension M.carrier poset.P H := ⟨τ, hτM, hτName, rfl⟩
    dsimp only [φMax]
    rw [realize_and, realize_and, ZFFormula.realize_subset hTransH (by simpa [ρMax] using hτH),
      realize_ball_of_transitive hTransH (by simpa [ρMax] using hτH),
      realize_ball_of_transitive hTransH (by simpa [ρMax, val_check hH.one_mem] using hTH)]
    simp only [Function.comp_apply, ρMax, envCons_zero, envCons_succ, val_check hH.one_mem]
    refine and_congr Iff.rfl (and_congr (forall_congr' fun s => imp_congr_right fun hs => ?_)
      (forall_congr' fun x => imp_congr_right fun hx => ?_))
    · rw [realize_ball_of_transitive hTransH (by simpa using hτH)]
      refine forall_congr' fun t => imp_congr_right fun ht => ?_
      rw [realize_imp, realize_not, realize_eq, realize_not,
        ZFFormula.realize_subset hTransH (by simpa using hTransH hτH hs)]
      simp only [envCons_zero, envCons_succ]
    · rw [realize_bex_of_transitive hTransH (by simpa using hτH)]
      refine exists_congr fun y => and_congr_right fun hy => ?_
      rw [realize_or, ZFFormula.realize_subset hTransH (by simpa using hTransH hTH hx),
        ZFFormula.realize_subset hTransH (hTransH hτH hy)]
      simp only [envCons_zero, envCons_succ]
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φMax hρM hρN).mp
    ((hRealMax G hG).mpr ⟨hA'Sub, hA'Anti, hA'Max⟩)
  -- Apply `b2_countablyClosed_souslin_dense_step` and `hG.meets_definable_denseBelow`.
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hFM := b2_definable2_forcesCheckMem poset hτM
  let Q (q : ZFSet.{u}) : Prop :=
    ∃ α ∈ aleph1In M.carrier, ∀ t ∈ T, dom t = α →
      ∃ y ∈ T, y ⊆ t ∧ ForcesMem poset q (check poset.one y) τ
  have hQDef : Definable1 M.carrier Q :=
    (DefinablePred.bex_const hTrans aleph1In_mem
      (DefinablePred.ball_const hTrans hTM
        ((Delta0Pred.isDom hTrans hNe 0 1).toDefinable.imp
          (DefinablePred.bex_const hTrans hTM
            ((Delta0Pred.subset hTrans hNe 0 1).toDefinable.and
              (hFM.reindex (fun | 0 => 3 | 1 => 0 | n => n))))))).of_iff fun _ _ => by
      simp only [Q, Function.comp_apply, envCons_zero, envCons_succ, eq_comm]
  have hDenseE : ∀ r ∈ poset.P, poset.Le r p₀ → ∀ x ∈ T,
      ∃ s ∈ T, x ⊆ s ∧ ∃ r' ∈ poset.P, poset.Le r' r ∧
        ∃ y ∈ T, y ⊆ s ∧ ForcesMem poset r' (check poset.one y) τ := by
    intro r hrP hrp₀ x hxT
    obtain ⟨H, hH, hrH⟩ := exists_generic M poset hrP
    have hp₀H := hH.upward hrH (hG.subset hp₀G) hrp₀
    obtain ⟨hHSub, _, hHMax⟩ :=
      (hRealMax H hH).mp ((truth_lemma hH φMax hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)
    obtain ⟨y, hyH, hxy⟩ := hHMax x hxT
    have hyT := hHSub hyH
    obtain ⟨r₁, hr₁H, hr₁F⟩ := (truth_mem hH (check_mem poset.one_mem (hTrans hTM hyT)) hτM
      (isName_check poset.one_mem_P y) hτName).mp (by rwa [val_check hH.one_mem])
    obtain ⟨r', hr'H, hr'r, hr'r₁⟩ := hH.directed hrH hr₁H
    have hr'F := ForcesMem.mono hr₁F hr'r₁
    rcases hxy with hsub | hsub
    · exact ⟨y, hyT, hsub, r', hH.subset hr'H, hr'r, y, hyT, fun _ h => h, hr'F⟩
    · exact ⟨x, hxT, fun _ h => h, r', hH.subset hr'H, hr'r, y, hyT, hsub, hr'F⟩
  have hQDense : ∀ p ∈ poset.P, poset.Le p p₀ → ∃ q ∈ poset.P, poset.Le q p ∧ Q q :=
    fun p hpP hpp₀ =>
      b2_countablyClosed_souslin_dense_step poset hClosed hTM hT hτM hpP hpp₀ hDenseE
  obtain ⟨q, hqG, ⟨α, hα1, hqSpec⟩, _⟩ := hG.meets_definable_denseBelow hp₀G hQDef hQDense
  -- Every `x ∈ val G τ` has `dom x ∈ insert α α ∈ ω₁^M`!
  have hαSucc1 : insert α α ∈ aleph1In M.carrier := isLimitOrdinal_aleph1In.2.2 α hα1
  obtain ⟨_, _, _, hBM, hBCnt⟩ := b2_souslin_level_and_below hTM hT hαSucc1
  have hA'SubB : val G τ ⊆ ZFSet.sep (fun t => dom t ∈ insert α α) T := by
    intro x hxG
    have hxT := hA'Sub hxG
    refine ZFSet.mem_sep.mpr ⟨hxT, ?_⟩
    obtain ⟨β, hβ1, hxF⟩ := hT.1 x hxT
    have hDomEq : dom x = β := dom_eq_of_isFunc hxF
    rw [hDomEq, ZFSet.mem_insert_iff]
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hβ1)
        (isOrdinal_aleph1In.mem hα1) with hlt | rfl | hgt
    · exact Or.inr hlt
    · exact Or.inl rfl
    · exfalso
      have hαDom : α ∈ dom x := hDomEq.symm ▸ hgt
      let t := ZFSet.sep (fun p => ∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) x
      have htT : t ∈ T := hT.2.2.1 x hxT α hαDom
      have htSubx : t ⊆ x := ZFSet.sep_subset
      have htDom : dom t = α := by
        ext γ; rw [mem_dom]; constructor
        · rintro ⟨b, hgb⟩
          obtain ⟨_, γ', hγ', _, _, hEq⟩ := ZFSet.mem_sep.mp hgb
          exact (ZFSet.pair_inj.mp hEq).1 ▸ hγ'
        · intro hγα
          obtain ⟨b, hgb, _⟩ := hxF.2 γ ((isOrdinal_aleph1In.mem hβ1).isTransitive _ hgt hγα)
          exact ⟨b, ZFSet.mem_sep.mpr ⟨hgb, γ, hγα, b, (ZFSet.pair_mem_prod.mp (hxF.1 hgb)).2, rfl⟩⟩
      obtain ⟨y, hyT, hyt, hyF⟩ := hqSpec t htT htDom
      have hyG : y ∈ val G τ := by
        have hm := (truth_mem hG (check_mem poset.one_mem (hTrans hTM hyT)) hτM
          (isName_check poset.one_mem_P y) hτName).mpr ⟨q, hqG, hyF⟩
        rwa [val_check hG.one_mem] at hm
      have hyx : y ⊆ x := fun z hz => htSubx (hyt hz)
      have hyNe : y ≠ x := fun hEq => by
        subst hEq
        have hSub : dom y ⊆ dom t := fun z hz =>
          let ⟨w, hzw⟩ := mem_dom.mp hz; mem_dom.mpr ⟨w, hyt hzw⟩
        have hαDomT : α ∈ dom t := hSub hαDom
        rw [htDom] at hαDomT
        exact ZFSet.mem_irrefl α hαDomT
      exact hA'Anti y hyG x hxG hyNe hyx
  have : TransitiveModel MG := (M.extend poset hG).model
  have hBCntMG : IsCountableIn MG (ZFSet.sep (fun t => dom t ∈ insert α α) T) :=
    let ⟨f, hfM, hfInj⟩ := hBCnt; ⟨f, subset_genericExtension poset hG.one_mem hfM, hfInj⟩
  exact isCountableIn_of_subset hAMG (subset_genericExtension poset hG.one_mem hBM)
    (fun z hz => hA'SubB (hAA' hz)) hBCntMG

end CountablyClosedForcing

end TopologyByExample.Forcing
