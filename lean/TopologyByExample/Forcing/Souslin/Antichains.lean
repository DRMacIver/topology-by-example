/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Preservation.NiceNames
public import TopologyByExample.Forcing.Souslin.Poset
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
  obtain ⟨A, hA, hAW, hmax⟩ :=
    exists_max_antichain_in_subset (souslinTreePoset T hTM hT) hWM hWT
  obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn _).mp hA
  refine ⟨A, hAM, hAW, fun s hs t ht hne hst ↦ hAnti.2 s hs t ht hne
    ((souslinTreePoset_compat_iff hTM hT (hWT (hAW hs)) (hWT (hAW ht))).mpr (.inl hst)),
    fun t ht ↦ ?_⟩
  obtain ⟨y, hy, hty⟩ := hDense t ht
  obtain ⟨a, ha, u, hu, huy, hua⟩ := hmax y hy
  refine ⟨a, ha, souslin_compat_comparable hTM hT ⟨u, hu, hua,
    (souslinTreePoset_le_iff hTM hT).mpr ⟨hu, ht, hty.trans ?_⟩⟩⟩
  exact ((souslinTreePoset_le_iff hTM hT).mp huy).2.2

end TopologyByExample.Forcing
