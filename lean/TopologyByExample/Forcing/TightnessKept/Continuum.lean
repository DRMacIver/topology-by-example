/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TightnessKept.Internal
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# The continuum hypothesis gives inseparable steps

Let `A` be an increasing `ω₁`-tower in a model of the continuum hypothesis, and list the sets of
natural numbers in type `ω₁`. For `α < ω₁` choose `g α > α` so large that each of the first `α` sets
in the list which has infinite intersection with some `A β \ A α` has infinite intersection
with `A (g α) \ A α`. These steps are inseparable. For let `W` be a set of natural numbers. If `W`
has finite intersection with `A β \ A α` for some `α` and all `β`, then the same is true for all
larger `α`, so that `W` is almost disjoint from all late steps. Otherwise it has infinite
intersection with all late steps.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Two natural numbers are both less than all sufficiently large natural numbers. -/
theorem exists_common_bound {k l : ZFSet.{u}} (hk : k ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega) :
    ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n → k ∈ n ∧ l ∈ n := by
  have ho (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) := isOrdinal_omega.mem hn
  rcases (ho k hk).mem_trichotomous (ho l hl) with h | rfl | h
  · exact ⟨l, hl, fun n hn hln ↦ ⟨(ho n hn).isTransitive _ hln h, hln⟩⟩
  · exact ⟨k, hk, fun n _ h ↦ ⟨h, h⟩⟩
  · exact ⟨k, hk, fun n hn hkn ↦ ⟨hkn, (ho n hn).isTransitive _ hkn h⟩⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N] {A : ZFSet.{u}}

/-- The set `W` has infinite intersection with `A β \ A α`. -/
private def Hit (A W α β : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ n ∈ W ∧ ZFSet.pair β n ∈ A ∧ ZFSet.pair α n ∉ A

/-- A set which has infinite intersection with `A β \ A α` has infinite intersection with
`A γ \ A δ` if `δ ≤ α` and `β ≤ γ`. -/
private theorem Hit.mono {o W α β γ δ : ZFSet.{u}} (hA : IsIncreasingTowerOn o A)
    (h : Hit A W α β) (hα : α ∈ o) (hγ : γ ∈ o) (hβγ : β = γ ∨ β ∈ γ) (hδα : δ = α ∨ δ ∈ α) :
    Hit A W δ γ := by
  have ha {σ τ : ZFSet.{u}} (hτ : τ ∈ o) (hσ : σ = τ ∨ σ ∈ τ) : ∃ k ∈ ZFSet.omega,
      ∀ n ∈ ZFSet.omega, k ∈ n → ZFSet.pair σ n ∈ A → ZFSet.pair τ n ∈ A := by
    rcases hσ with rfl | hσ
    · exact ⟨∅, ZFSet.omega_zero, fun _ _ _ h ↦ h⟩
    · exact (hA.2 τ hτ σ hσ).1
  intro k hk
  obtain ⟨k₁, hk₁, h₁⟩ := ha hγ hβγ
  obtain ⟨k₂, hk₂, h₂⟩ := ha hα hδα
  obtain ⟨l, hl, hl'⟩ := exists_common_bound hk₁ hk₂
  obtain ⟨m, hm, hm'⟩ := exists_common_bound hk hl
  obtain ⟨n, hn, hmn, hW, hβ, hnα⟩ := h m hm
  obtain ⟨hkn, hln⟩ := hm' n hn hmn
  obtain ⟨hn₁, hn₂⟩ := hl' n hn hln
  exact ⟨n, hn, hkn, hW, h₁ n hn hn₁ hβ, fun h ↦ hnα (h₂ n hn hn₂ h)⟩

/-- Under the continuum hypothesis every increasing `ω₁`-tower has inseparable steps. -/
theorem inseparableStepsIn_of_chIn (hCH : CHIn N) : InseparableStepsIn N := by
  intro A hA hT
  obtain ⟨j, hj, hjf, hji⟩ := hCH
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hP : powersetIn N ZFSet.omega ∈ N := powersetIn_mem hω
  have hO : aleph1In N ∈ N := aleph1In_mem
  have hOo : ZFSet.IsOrdinal (aleph1In N) := isOrdinal_aleph1In
  -- the choice of `g α`
  let R (α β : ZFSet.{u}) : Prop := α ∈ β ∧ ∀ v ∈ α, ∀ W ∈ powersetIn N ZFSet.omega,
    ZFSet.pair W v ∈ j → (∃ γ ∈ aleph1In N, Hit A W α γ) → Hit A W α β
  have hR : ∀ α ∈ aleph1In N, ∃ β ∈ aleph1In N, R α β := fun α hα ↦ by
    have hαN : α ∈ N := trans hO hα
    have hαc : IsCountableIn N α := hasInjectionIn_of_mem_cardSuccIn hω hα
    obtain ⟨β, hβ, h⟩ := exists_countable_bound (N := N) hαN hαc
      (R := fun v γ ↦ ∀ W ∈ powersetIn N ZFSet.omega, ZFSet.pair W v ∈ j →
        (∃ γ' ∈ aleph1In N, Hit A W α γ') → Hit A W α γ) (by unfold Hit; zfdef) fun v hv ↦ by
          by_cases h : ∃ W ∈ powersetIn N ZFSet.omega, ZFSet.pair W v ∈ j ∧
              ∃ γ' ∈ aleph1In N, Hit A W α γ'
          · obtain ⟨W, hW, hWv, γ, hγ, h⟩ := h
            refine ⟨γ, hγ, fun W' hW' hWv' _ ↦ ?_⟩
            obtain rfl := hji W hW W' hW' v (ZFSet.pair_mem_prod.mp (hjf.1 hWv)).2 hWv hWv'
            exact h
          · exact ⟨α, hα, fun W hW hWv h' ↦ (h ⟨W, hW, hWv, h'⟩).elim⟩
    obtain ⟨δ, hδ, hαδ, hβδ⟩ : ∃ δ ∈ aleph1In N, α ∈ δ ∧ β ⊆ δ := by
      have hs := isLimitOrdinal_aleph1In.2.2 α hα
      rcases (hOo.mem hβ).mem_trichotomous (hOo.mem hs) with h | h | h
      · exact ⟨_, hs, ZFSet.mem_insert _ _, (hOo.mem hs).isTransitive _ h⟩
      · exact ⟨_, hs, ZFSet.mem_insert _ _, h ▸ fun _ h ↦ h⟩
      · exact ⟨β, hβ, (hOo.mem hβ).isTransitive _ h (ZFSet.mem_insert _ _), fun _ h ↦ h⟩
    refine ⟨δ, hδ, hαδ, fun v hv W hW hWv hex ↦ ?_⟩
    obtain ⟨γ, hγ, hs⟩ := h v hv
    exact (hs W hW hWv hex).mono hT hα hδ (.inr (hβδ hγ)) (.inl rfl)
  obtain ⟨g, hg, hgf, hgR⟩ := Singular.select_rel hO hO (R := R) (by unfold R Hit; zfdef) hR
  let Y := ZFSet.sep (fun z ↦ ∃ α ∈ aleph1In N, ∃ n ∈ ZFSet.omega, z = ZFSet.pair α n ∧
    ∃ β ∈ aleph1In N, ZFSet.pair α β ∈ g ∧ ZFSet.pair β n ∈ A ∧ ZFSet.pair α n ∉ A)
      (ZFSet.prod (aleph1In N) ZFSet.omega)
  have hY : Y ∈ N := sep_mem_of_definable (by zfdef) (prod_mem hO hω)
  have hsteps : IsStepsOf (aleph1In N) A g Y := fun α hα β hβ hαβ ↦ by
    refine ⟨(hgR α β hαβ).1, fun n hn ↦ ⟨fun h ↦ ?_, fun ⟨h1, h2⟩ ↦ ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩, α, hα, n, hn, rfl, β, hβ, hαβ, h1, h2⟩⟩⟩
    obtain ⟨-, α', -, n', -, he, β', -, hαβ', h1, h2⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain rfl := (isFunction_of_isFunc hgf).2 _ _ _ hαβ hαβ'
    exact ⟨h1, h2⟩
  refine ⟨g, hg, hgf, Y, hY, hsteps, fun W hW ↦ ?_⟩
  have hval (α : ZFSet.{u}) (hα : α ∈ aleph1In N) : ∃ β ∈ aleph1In N, ZFSet.pair α β ∈ g ∧ α ∈ β ∧
      (∀ n ∈ ZFSet.omega, ZFSet.pair α n ∈ Y ↔ ZFSet.pair β n ∈ A ∧ ZFSet.pair α n ∉ A) := by
    obtain ⟨β, hβ, -⟩ := hgf.2 α hα
    have hβ1 := (ZFSet.pair_mem_prod.mp (hgf.1 hβ)).2
    exact ⟨β, hβ1, hβ, hsteps α hα β hβ1 hβ⟩
  let W' := ZFSet.sep (· ∈ W) ZFSet.omega
  have hW' : W' ∈ powersetIn N ZFSet.omega := (mem_powersetIn hω).mpr
    ⟨sep_mem_of_definable (by zfdef) hω, ZFSet.sep_subset⟩
  obtain ⟨v, hv, -⟩ := hjf.2 W' hW'
  have hv1 := (ZFSet.pair_mem_prod.mp (hjf.1 hv)).2
  have hlate {δ α : ZFSet.{u}} (hδ : δ ∈ aleph1In N) (hα : α ∈ aleph1In N) (h : α ∉ insert δ δ) :
      δ ∈ α := by
    rcases (hOo.mem hδ).mem_trichotomous (hOo.mem hα) with h' | rfl | h'
    exacts [h', (h (ZFSet.mem_insert _ _)).elim, (h (ZFSet.mem_insert_of_mem _ h')).elim]
  by_cases hact : ∀ α ∈ aleph1In N, ∃ β ∈ aleph1In N, Hit A W' α β
  · refine .inr ⟨_, isLimitOrdinal_aleph1In.2.2 v hv1, fun α hα ⟨k, hk, hout⟩ ↦ ?_⟩
    by_contra hn
    obtain ⟨β, hβ, hαβ, -, hYβ⟩ := hval α hα
    obtain ⟨n, hn, hkn, hnW, h1, h2⟩ :=
      (hgR α β hαβ).2 v (hlate hv1 hα hn) W' hW' hv (hact α hα) k hk
    exact hout n hn hkn ((hYβ n hn).mpr ⟨h1, h2⟩) (ZFSet.mem_sep.mp hnW).2
  · push Not at hact
    obtain ⟨δ, hδ, hno⟩ := hact
    refine .inl ⟨_, isLimitOrdinal_aleph1In.2.2 δ hδ, fun α hα ⟨k, hk, hin⟩ ↦ ?_⟩
    by_contra hn
    obtain ⟨β, hβ, -, hlt, hYβ⟩ := hval α hα
    refine hno β hβ (Hit.mono (α := α) (β := β) hT (fun l hl ↦ ?_) hα hβ (.inl rfl)
      (.inr (hlate hδ hα hn)))
    obtain ⟨m, hm, hm'⟩ := exists_common_bound hk hl
    obtain ⟨n, hn, hmn, h1, h2⟩ := (hT.2 β hβ α hlt).2 m hm
    obtain ⟨hkn, hln⟩ := hm' n hn hmn
    exact ⟨n, hn, hln, ZFSet.mem_sep.mpr ⟨hn, hin n hn hkn ((hYβ n hn).mpr ⟨h1, h2⟩)⟩, h1, h2⟩

end TopologyByExample.Forcing
