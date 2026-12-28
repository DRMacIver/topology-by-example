/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProductMeasuresStable

/-!
# Slots for the elements of small sets

Let `κ` be an infinite cardinal of a transitive model. In the model one can assign to each set `S`
of size less than `κ` and each `i ∈ S` an ordinal below `κ` outside `S`, different ones for
different `i`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.FiniteControl

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry FanReflection

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ lam : ZFSet.{u}}

private theorem triple_def {h : ZFSet.{u}} (hh : h ∈ M) (a b c : ℕ) :
    DefinablePred M (fun ρ ↦ ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ h) :=
  slot_def hh a b c

/-- Some row of an injection of `κ × κ` into `κ` misses a given small set. -/
private theorem exists_row (hk : κ ∈ M) (hc : IsCardinalIn M κ) {h S : ZFSet.{u}} (hh : h ∈ M)
    (hi : IsInjection (ZFSet.prod κ κ) κ h) (hS : S ∈ pKappaLambdaIn M κ lam) (hl : lam ∈ M) :
    ∃ δ ∈ κ, ∀ η ∈ κ, ∀ ξ ∈ S, ZFSet.pair (ZFSet.pair δ η) ξ ∉ h := by
  obtain ⟨hSM, _, γ, hγ, hSγ⟩ := (mem_pKappaLambdaIn hl).mp hS
  by_contra hcon
  push Not at hcon
  have hd : Definable2 M (fun δ ξ ↦ ∃ η ∈ κ, ZFSet.pair (ZFSet.pair δ η) ξ ∈ h) :=
    DefinablePred.bex_const trans hk (triple_def hh 1 0 2)
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hk hSM hd (fun δ hδ ↦ by
    obtain ⟨η, hη, ξ, hξ, hp⟩ := hcon δ hδ
    exact ⟨ξ, hξ, η, hη, hp⟩)
  have hinj : HasInjectionIn M κ S := by
    refine ⟨F, hF, isInjection_of_apply_inj hFf fun δ hδ δ' hδ' he ↦ ?_⟩
    obtain ⟨η, hη, h1⟩ := hFs δ hδ
    obtain ⟨η', hη', h2⟩ := hFs δ' hδ'
    rw [he] at h1
    have h3 := hi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hδ, hη⟩) _ (ZFSet.pair_mem_prod.mpr ⟨hδ', hη'⟩) _
      (ZFSet.pair_mem_prod.mp (hi.1.1 h1)).2 h1 h2
    exact (ZFSet.pair_inj.mp h3).1
  exact hc.2 γ hγ (hasInjectionIn_trans hk hSM (trans hk hγ) hinj hSγ)

/-- There is a system of slots in the model. -/
theorem exists_slots (hk : κ ∈ M) (hc : IsCardinalIn M κ) (hω : ZFSet.omega ⊆ κ) (hl : lam ∈ M) :
    ∃ Λ ∈ M, Slots κ (pKappaLambdaIn M κ lam) Λ := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hI : pKappaLambdaIn M κ lam ∈ M := pKappaLambdaIn_mem hk hl
  have hlk := prod_mem hl hk
  have hpow := powersetIn_mem hlk
  obtain ⟨h, hh, hi⟩ := hasInjectionIn_card_prod_self hk hc hω
  obtain ⟨Δ, hΔ, hΔf, hΔs⟩ := exists_selector_of_definable hI hk
    (P := fun S δ ↦ ∀ η ∈ κ, ∀ ξ ∈ S, ZFSet.pair (ZFSet.pair δ η) ξ ∉ h)
    (DefinablePred.ball_const ht hk (DefinablePred.ball ht 1 (triple_def hh 3 1 0).not))
    fun S hS ↦ exists_row hk hc hh hi hS hl
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hI hpow
    (P := fun S f ↦ IsInjection S κ f)
    ((Delta0Pred.isInjection ht hn 1 0 2).toDefinable.spec hk) fun S hS ↦ by
      obtain ⟨hSM, hSl, γ, hγ, hSγ⟩ := (mem_pKappaLambdaIn hl).mp hS
      obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans hSM (ht hk hγ) hk hSγ
        (hasInjectionIn_of_subset (ht hk hγ) (hc.1.isTransitive _ hγ))
      refine ⟨f, (mem_powersetIn hlk).mpr ⟨hf, fun z hz ↦ ?_⟩, hfi⟩
      obtain ⟨i, hi, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hfi.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hSl hi, hξ⟩
  let Q (S i ξ : ZFSet.{u}) : Prop := i ∈ S ∧ ∃ δ ∈ κ, ZFSet.pair S δ ∈ Δ ∧
    ∃ f ∈ powersetIn M (ZFSet.prod lam κ), ZFSet.pair S f ∈ F ∧
      ∃ η ∈ κ, ZFSet.pair i η ∈ f ∧ ZFSet.pair (ZFSet.pair δ η) ξ ∈ h
  have hQ : DefinablePred M (fun ρ ↦ Q (ρ 0) (ρ 1) (ρ 2)) :=
    (DefinablePred.mem hn 1 0).and (DefinablePred.bex_const ht hk
      ((Delta0Pred.pair_mem_const ht hn hΔ 1 0).toDefinable.and (DefinablePred.bex_const ht hpow
        ((Delta0Pred.pair_mem_const ht hn hF 2 0).toDefinable.and (DefinablePred.bex_const ht hk
          ((Delta0Pred.pair_mem ht hn 4 0 1).toDefinable.and (triple_def hh 2 0 5)))))))
  let Q' (w ξ : ZFSet.{u}) : Prop := ∃ S ∈ pKappaLambdaIn M κ lam, ∃ i ∈ lam,
    w = ZFSet.pair S i ∧ Q S i ξ
  have hQ' : Definable2 M Q' := DefinablePred.bex_const ht hI (DefinablePred.bex_const ht hl
    ((Delta0Pred.isPair ht hn 1 0 2).toDefinable.and
      (hQ.reindex (fun | 0 => 1 | 1 => 0 | _ => 3))))
  have key {S i ξ : ZFSet.{u}} : Slot (ZFSet.pairSep Q' (ZFSet.prod (pKappaLambdaIn M κ lam) lam) κ)
      S i ξ ↔ S ∈ pKappaLambdaIn M κ lam ∧ i ∈ lam ∧ ξ ∈ κ ∧ Q S i ξ := by
    constructor
    · intro hs
      obtain ⟨w, _, ξ', hξ, he, S', hS, i', hi', hw, hq⟩ := ZFSet.mem_pairSep.mp hs
      obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h1.trans hw)
      exact ⟨hS, hi', hξ, hq⟩
    · rintro ⟨hS, hi', hξ, hq⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hS, hi'⟩, ξ, hξ, rfl, S, hS, i, hi',
        rfl, hq⟩
  -- the values of the two selectors
  have hΔu {S δ : ZFSet.{u}} (hp : ZFSet.pair S δ ∈ Δ) : δ = apply Δ S :=
    (apply_eq_of_mem (isFunction_of_isFunc hΔf) hp).symm
  have hFu {S f : ZFSet.{u}} (hp : ZFSet.pair S f ∈ F) : f = apply F S :=
    (apply_eq_of_mem (isFunction_of_isFunc hFf) hp).symm
  refine ⟨_, pairSep_mem hQ' (prod_mem hI hl) hk, ⟨fun S hS i hiS ↦ ?_, fun h1 h2 ↦ ?_,
    fun h1 hξS ↦ ?_, fun h1 h2 ↦ ?_⟩⟩
  · have hf := hFs S hS
    have hiκ := graph hf.1 hiS
    have hη := apply_mem_codomain hf.1 hiS
    have hδ := apply_mem_codomain hΔf hS
    have hp := ZFSet.pair_mem_prod.mpr ⟨hδ, hη⟩
    have hξ := apply_mem_codomain hi.1 hp
    exact ⟨_, hξ, key.mpr ⟨hS, ((mem_pKappaLambdaIn hl).mp hS).2.1 hiS, hξ, hiS, _, hδ,
      graph hΔf hS, _, apply_mem_codomain hFf hS, graph hFf hS, _, hη, hiκ, graph hi.1 hp⟩⟩
  · obtain ⟨hS, _, _, _, δ, _, hδ, f, _, hf, η, _, hη, hξ⟩ := key.mp h1
    obtain ⟨_, _, _, _, δ', _, hδ', f', _, hf', η', _, hη', hξ'⟩ := key.mp h2
    obtain rfl := (hΔu hδ).trans (hΔu hδ').symm
    obtain rfl := (hFu hf).trans (hFu hf').symm
    have hf'' := hFu hf ▸ hFs _ hS
    obtain rfl := (isFunction_of_isFunc hf''.1).2 _ _ _ hη hη'
    exact (isFunction_of_isFunc hi.1).2 _ _ _ hξ hξ'
  · obtain ⟨hS, _, _, _, δ, _, hδ, f, _, _, η, hη, _, hξ⟩ := key.mp h1
    exact hΔs _ hS η hη _ hξS (hΔu hδ ▸ hξ)
  · obtain ⟨hS, _, hξκ, hiS, δ, hδκ, hδ, f, _, hf, η, hη, hηf, hξ⟩ := key.mp h1
    obtain ⟨_, _, _, hiS', δ', hδκ', hδ', f', _, hf', η', hη', hηf', hξ'⟩ := key.mp h2
    obtain rfl := (hFu hf).trans (hFu hf').symm
    have hf'' := hFu hf ▸ hFs _ hS
    have h3 := hi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hδκ, hη⟩) _ (ZFSet.pair_mem_prod.mpr ⟨hδκ', hη'⟩) _
      hξκ hξ hξ'
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp h3
    exact hf''.2 _ hiS _ hiS' _ hη hηf hηf'

end TopologyByExample.OpenProblems.Resolved.FiniteControl
