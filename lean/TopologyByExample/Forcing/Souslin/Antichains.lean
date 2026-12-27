/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableUnions
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.Definability.Choice

/-!
# Countable parts and maximal antichains of Souslin trees

The levels and the bounded initial parts of a Souslin tree are countable. Every dense set of nodes
contains a maximal antichain of the tree.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A level of a normal binary Souslin tree is countable in `M`. -/
theorem isCountableIn_treeLevel {N : Set ZFSet.{u}} [TransitiveModel N] {T α : ZFSet.{u}}
    (hTM : T ∈ N) (hT : IsBinarySouslinTreeIn N T) (hα : α ∈ aleph1In N) :
    IsCountableIn N (ZFSet.sep (fun t => dom t = α) T) := by
  have hαM : α ∈ N := trans aleph1In_mem hα
  have hLevM : ZFSet.sep (fun t => dom t = α) T ∈ N :=
    sep_mem_of_definable ((pureDelta0_dom_eq 0 1).toDefinablePred.reindex
      (fun | 0 => 1 | _ => 0) |>.spec hαM |>.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]) hTM
  refine hT.2.2.2.2.2 _ hLevM ZFSet.sep_subset fun s hs t ht hne hst => ?_
  obtain ⟨hsT, hds⟩ := ZFSet.mem_sep.mp hs
  obtain ⟨htT, hdt⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨γ₁, _, hsF⟩ := hT.1 s hsT
  obtain ⟨γ₂, _, htF⟩ := hT.1 t htT
  have hEq : s = t := ZFSet.ext fun pr => ⟨fun h => hst h, fun h => by
    obtain ⟨x, y, rfl⟩ := (isFunction_of_isFunc htF).1 pr h
    have hxDom : x ∈ dom s := hds.symm ▸ hdt ▸ mem_dom.mpr ⟨y, h⟩
    obtain ⟨y', hy'⟩ := mem_dom.mp hxDom
    have hyEq : y' = y := (isFunction_of_isFunc htF).2 x y' y (hst hy') h
    exact hyEq ▸ hy'⟩
  exact hne hEq

/-- The initial segment `T_{< δ} = { t ∈ T | dom t ∈ δ }` of a normal binary Souslin tree is
countable in `M` whenever `δ ∈ ω₁^M`. -/
theorem isCountableIn_treeBelow {N : Set ZFSet.{u}} [TransitiveModel N] {T δ : ZFSet.{u}}
    (hTM : T ∈ N) (hT : IsBinarySouslinTreeIn N T) (hδ : δ ∈ aleph1In N) :
    IsCountableIn N (ZFSet.sep (fun t => dom t ∈ δ) T) := by
  have hδM : δ ∈ N := trans aleph1In_mem hδ
  have hδCtbl : IsCountableIn N δ := isCountableIn_of_mem_aleph1In hδ
  let F := ZFSet.sep (fun L => ∃ α ∈ δ, L = ZFSet.sep (fun t => dom t = α) T) (powersetIn N T)
  have hFM : F ∈ N := by
    have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, (∀ t ∈ ρ 0, t ∈ ρ 2 ∧ dom t = α) ∧
          (∀ t ∈ ρ 2, dom t = α → t ∈ ρ 0)) :=
      (PureDelta0.bex 1
        ((PureDelta0.ball 1 ((PureDelta0.mem 0 4).and (pureDelta0_dom_eq 0 1))).and
          (PureDelta0.ball 3 ((pureDelta0_dom_eq 0 1).imp (PureDelta0.mem 0 2))))).of_iff
        fun ρ => by simp only [envCons_zero, envCons_succ]
    refine sep_mem_of_definable ((hForm.toDefinable1 [δ, T] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)).of_iff fun ρ _ => ?_) (powersetIn_mem hTM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD, List.getElem?_cons_zero,
      List.getElem?_cons_succ, Option.getD_some]
    refine exists_congr fun α => and_congr_right fun _ => ?_
    constructor
    · rintro ⟨h1, h2⟩
      exact ZFSet.ext fun t => by
        rw [ZFSet.mem_sep]
        exact ⟨fun ht => h1 t ht, fun ⟨htT, hdt⟩ => h2 t htT hdt⟩
    · intro hEq
      rw [hEq]
      exact ⟨fun t ht => ZFSet.mem_sep.mp ht, fun t htT hdt => ZFSet.mem_sep.mpr ⟨htT, hdt⟩⟩
  have hFCtbl : IsCountableIn N F := by
    -- Surjection from `δ` to `F` via `α ↦ { t ∈ T | dom t = α }`.
    have hSurjDef : Definable2 N (fun α L => L = ZFSet.sep (fun t => dom t = α) T) := by
      have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ t ∈ ρ 1, t ∈ ρ 2 ∧ dom t = ρ 0) ∧
          (∀ t ∈ ρ 2, dom t = ρ 0 → t ∈ ρ 1)) :=
        ((PureDelta0.ball 1 ((PureDelta0.mem 0 3).and (pureDelta0_dom_eq 0 1))).and
          (PureDelta0.ball 2 ((pureDelta0_dom_eq 0 1).imp (PureDelta0.mem 0 2)))).of_iff
          fun ρ => by simp only [envCons_zero, envCons_succ]
      refine ((hForm.toDefinablePred.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hTM).of_iff
        fun ρ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        constructor
        · rintro ⟨h1, h2⟩
          exact ZFSet.ext fun t => by
            rw [ZFSet.mem_sep]
            exact ⟨fun ht => h1 t ht, fun ⟨htT, hdt⟩ => h2 t htT hdt⟩
        · intro hEq
          rw [hEq]
          exact ⟨fun t ht => ZFSet.mem_sep.mp ht, fun t htT hdt => ZFSet.mem_sep.mpr ⟨htT, hdt⟩⟩
    obtain ⟨g, hgM, hgF, hgSpec⟩ := exists_selector_of_definable hδM hFM hSurjDef (fun α hα => by
      have hαM := trans hδM hα
      have hLM : ZFSet.sep (fun t => dom t = α) T ∈ N :=
        sep_mem_of_definable ((pureDelta0_dom_eq 0 1).toDefinablePred.reindex
          (fun | 0 => 1 | _ => 0) |>.spec hαM |>.of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]) hTM
      exact ⟨_, ZFSet.mem_sep.mpr
        ⟨(mem_powersetIn hTM).mpr ⟨hLM, ZFSet.sep_subset⟩, α, hα, rfl⟩, rfl⟩)
    have hInj : HasInjectionIn N F δ := hasInjectionIn_of_hasSurjectionIn hFM hδM
      ⟨g, hgM, hgF, fun L hLF => by
        obtain ⟨_, α, hα, rfl⟩ := ZFSet.mem_sep.mp hLF
        refine ⟨α, hα, ?_⟩
        rw [← hgSpec α hα]
        exact pair_apply_mem (isFunction_of_isFunc hgF) (dom_eq_of_isFunc hgF ▸ hα)⟩
    exact hasInjectionIn_trans hFM hδM omega_mem hInj hδCtbl
  have hEq : ZFSet.sep (fun t => dom t ∈ δ) T = ZFSet.sUnion F := ZFSet.ext fun t => by
    rw [ZFSet.mem_sep, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨htT, hdt⟩
      have hdtM := trans hδM hdt
      have hLM : ZFSet.sep (fun s => dom s = dom t) T ∈ N :=
        sep_mem_of_definable ((pureDelta0_dom_eq 0 1).toDefinablePred.reindex
          (fun | 0 => 1 | _ => 0) |>.spec hdtM |>.of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]) hTM
      exact ⟨ZFSet.sep (fun s => dom s = dom t) T,
        ZFSet.mem_sep.mpr ⟨(mem_powersetIn hTM).mpr ⟨hLM, ZFSet.sep_subset⟩, dom t, hdt, rfl⟩,
        ZFSet.mem_sep.mpr ⟨htT, rfl⟩⟩
    · rintro ⟨L, hLF, htL⟩
      obtain ⟨_, α, hα, rfl⟩ := ZFSet.mem_sep.mp hLF
      obtain ⟨htT, hdt⟩ := ZFSet.mem_sep.mp htL
      exact ⟨htT, hdt ▸ hα⟩
  rw [hEq]
  refine isCountableIn_sUnion_of_isCountableIn hFM hFCtbl fun L hLF => ?_
  obtain ⟨_, α, hα, rfl⟩ := ZFSet.mem_sep.mp hLF
  exact isCountableIn_treeLevel hTM hT (isOrdinal_aleph1In.isTransitive _ hδ hα)

/-- Every dense subset of a normal binary Souslin tree `T` contains a maximal antichain of `T`. -/
theorem exists_maxAntichain_in_dense {N : Set ZFSet.{u}} [TransitiveModel N]
    {T W : ZFSet.{u}} (hTM : T ∈ N) (hT : IsBinarySouslinTreeIn N T)
    (hWM : W ∈ N) (hWT : W ⊆ T) (hDense : ∀ x ∈ T, ∃ y ∈ W, x ⊆ y) :
    ∃ A ∈ N, A ⊆ W ∧ (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t)) ∧
      ∀ t ∈ T, ∃ a ∈ A, a ⊆ t ∨ t ⊆ a := by
  -- Use `exists_max_antichain_in_subset` on the tree poset `(T, ⊇)` (reversed inclusion!).
  have h0T : ∃ r₀, r₀ ∈ T := by
    by_contra hNo; push Not at hNo
    exact hT.2.1 (ZFSet.ext fun x =>
      ⟨fun hx => (hNo x hx).elim, fun hx => (ZFSet.notMem_empty x hx).elim⟩)
  obtain ⟨r₀, hr₀⟩ := h0T
  have hEmptyT : (∅ : ZFSet.{u}) ∈ T := by
    obtain ⟨α, hα, hrF⟩ := hT.1 r₀ hr₀
    rcases ZFSet.eq_empty_or_nonempty α with rfl | ⟨γ, hγ⟩
    · have : r₀ = ∅ := ZFSet.ext fun z =>
        ⟨fun hz => by
          obtain ⟨a, b, rfl⟩ := (isFunction_of_isFunc hrF).1 z hz
          exact (ZFSet.notMem_empty a (ZFSet.pair_mem_prod.mp (hrF.1 hz)).1).elim,
         fun hz => (ZFSet.notMem_empty _ hz).elim⟩
      exact this ▸ hr₀
    · have h0α : (∅ : ZFSet.{u}) ∈ dom r₀ := by
        rw [dom_eq_of_isFunc hrF]
        rcases ZFSet.isOrdinal_empty.mem_trichotomous (isOrdinal_aleph1In.mem hα) with h | h | h
        · exact h
        · exact (ZFSet.notMem_empty γ (h ▸ hγ)).elim
        · exact (ZFSet.notMem_empty α h).elim
      have hSep := hT.2.2.1 r₀ hr₀ ∅ h0α
      have hEq : ZFSet.sep (fun p => ∃ γ ∈ (∅ : ZFSet.{u}), ∃ b ∈ zfNat.{u} 2,
          p = ZFSet.pair γ b) r₀ = ∅ :=
        ZFSet.ext fun p => ⟨fun hp => let ⟨_, γ, hγ, _⟩ := ZFSet.mem_sep.mp hp
          (ZFSet.notMem_empty γ hγ).elim, fun hp => (ZFSet.notMem_empty p hp).elim⟩
      exact hEq ▸ hSep
  let Tle := ZFSet.sep (fun p => ∃ s t, p = ZFSet.pair s t ∧ t ⊆ s) (ZFSet.prod T T)
  have hTleM : Tle ∈ N := sep_mem_of_definable
    ((PureDelta0.bex_pair 0 (PureDelta0.subset 0 1)).toDefinable1 [] (by simp)) (prod_mem hTM hTM)
  let Tpos : ForcingPoset N :=
    { P := T, le := Tle, one := ∅, P_mem := hTM, le_mem := hTleM, one_mem := empty_mem N,
      one_mem_P := hEmptyT, le_subset := ZFSet.sep_subset,
      le_refl := fun s hs => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hs⟩, s, s, rfl, fun _ h => h⟩,
      le_trans := fun s t u h1 h2 => by
        obtain ⟨hp1, s', t', hE1, hts⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨hp2, t'', u', hE2, hut⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨(ZFSet.pair_mem_prod.mp hp1).1, (ZFSet.pair_mem_prod.mp hp2).2⟩,
          s, u, rfl, fun _ h => hts (hut h)⟩,
      le_one := fun s hs => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hEmptyT⟩, s, ∅, rfl, ZFSet.empty_subset s⟩ }
  obtain ⟨A, hA, hAW, hmax⟩ := exists_max_antichain_in_subset Tpos hWM hWT
  obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn Tpos).mp hA
  refine ⟨A, hAM, hAW, fun s hs t ht hne hst => ?_, fun t ht => ?_⟩
  · exact hAnti.2 s hs t ht hne ⟨t, hWT (hAW ht),
      show ZFSet.pair t s ∈ Tle from ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hWT (hAW ht), hWT (hAW hs)⟩, t, s, rfl, hst⟩,
      .refl (hWT (hAW ht))⟩
  · obtain ⟨y, hyW, hty⟩ := hDense t ht
    obtain ⟨a, haA, u, huT, huy, hua⟩ := hmax y hyW
    have hya : y ⊆ u := by
      obtain ⟨_, _, _, hE, h⟩ := ZFSet.mem_sep.mp (show u.pair y ∈ Tle from huy)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE; exact h
    have hau : a ⊆ u := by
      obtain ⟨_, _, _, hE, h⟩ := ZFSet.mem_sep.mp (show u.pair a ∈ Tle from hua)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE; exact h
    have htu : t ⊆ u := fun _ h => hya (hty h)
    -- Two subsets of a function `u : α → 2` with ordinal domains are comparable!
    obtain ⟨α, hα, haF⟩ := hT.1 a (hWT (hAW haA))
    obtain ⟨γ, hγ, htF⟩ := hT.1 t ht
    obtain ⟨_, _, huF⟩ := hT.1 u huT
    have hda : dom a = α := dom_eq_of_isFunc haF
    have hdt : dom t = γ := dom_eq_of_isFunc htF
    refine ⟨a, haA, ?_⟩
    rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hγ) with h | h | h
    · left; intro pr hpr
      obtain ⟨i, b, rfl⟩ := (isFunction_of_isFunc haF).1 pr hpr
      have hiγ : i ∈ dom t := hdt ▸ (isOrdinal_aleph1In.mem hγ).isTransitive _ h
        (ZFSet.pair_mem_prod.mp (haF.1 hpr)).1
      obtain ⟨b', hb'⟩ := mem_dom.mp hiγ
      have hEqb : b = b' := (isFunction_of_isFunc huF).2 i b b' (hau hpr) (htu hb')
      exact hEqb.symm ▸ hb'
    · left; intro pr hpr
      obtain ⟨i, b, rfl⟩ := (isFunction_of_isFunc haF).1 pr hpr
      have hiγ : i ∈ dom t := hdt ▸ h ▸ (ZFSet.pair_mem_prod.mp (haF.1 hpr)).1
      obtain ⟨b', hb'⟩ := mem_dom.mp hiγ
      have hEqb : b = b' := (isFunction_of_isFunc huF).2 i b b' (hau hpr) (htu hb')
      exact hEqb.symm ▸ hb'
    · right; intro pr hpr
      obtain ⟨i, b, rfl⟩ := (isFunction_of_isFunc htF).1 pr hpr
      have hiα : i ∈ dom a := hda ▸ (isOrdinal_aleph1In.mem hα).isTransitive _ h
        (ZFSet.pair_mem_prod.mp (htF.1 hpr)).1
      obtain ⟨b', hb'⟩ := mem_dom.mp hiα
      have hEqb : b = b' := (isFunction_of_isFunc huF).2 i b b' (htu hpr) (hau hb')
      exact hEqb.symm ▸ hb'

end TopologyByExample.Forcing
