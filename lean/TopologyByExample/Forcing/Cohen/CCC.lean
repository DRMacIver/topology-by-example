/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.Poset
public import TopologyByExample.Forcing.Combinatorics.DeltaSystem
public import TopologyByExample.Forcing.Preservation.PropertyK
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Cohen forcing has property (K)

Among `ℵ₁` conditions of Cohen forcing there are uncountably many of which any two are compatible,
by the `Δ`-system lemma and because there are only countably many functions from a finite set to
`2`. In particular Cohen forcing has the countable chain condition.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

/-- Two Cohen conditions in `Add(ω, κ)` agreeing on their shared domain are compatible via
`p₁ ∪ p₂`. -/
theorem cohenPoset_union_compat {p₁ p₂ : ZFSet.{u}} (hκM : κ ∈ M)
    (hp₁ : p₁ ∈ (cohenPoset M κ hκM).P) (hp₂ : p₂ ∈ (cohenPoset M κ hκM).P)
    (hAgree : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ p₁ → ZFSet.pair x y₂ ∈ p₂ → y₁ = y₂) :
    (cohenPoset M κ hκM).Compat p₁ p₂ := by
  obtain ⟨hp₁M, hp₁sub, hp₁Fn, hp₁Fin⟩ := (mem_cohenPoset_P hκM).mp hp₁
  obtain ⟨hp₂M, hp₂sub, hp₂Fn, hp₂Fin⟩ := (mem_cohenPoset_P hκM).mp hp₂
  have hFn : IsFunction (p₁ ∪ p₂) := by
    refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (hp₁Fn.1 z) (hp₂Fn.1 z),
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
    · exact hp₁Fn.2 x y₁ y₂ h1 h2
    · exact hAgree x y₁ y₂ h1 h2
    · exact (hAgree x y₂ y₁ h2 h1).symm
    · exact hp₂Fn.2 x y₁ y₂ h1 h2
  have hDomU : dom (p₁ ∪ p₂) = dom p₁ ∪ dom p₂ := by
    ext x; simp only [mem_dom, ZFSet.mem_union]
    exact ⟨fun ⟨y, h⟩ => h.elim (fun h1 => Or.inl ⟨y, h1⟩) (fun h2 => Or.inr ⟨y, h2⟩),
      fun h => h.elim (fun ⟨y, h1⟩ => ⟨y, Or.inl h1⟩) (fun ⟨y, h2⟩ => ⟨y, Or.inr h2⟩)⟩
  have hU : p₁ ∪ p₂ ∈ (cohenPoset M κ hκM).P := (mem_cohenPoset_P hκM).mpr
    ⟨TransitiveModel.union_mem hp₁M hp₂M,
     fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hp₁sub h) (fun h => hp₂sub h),
     hFn, hDomU ▸ isFiniteIn_union (dom_mem hp₁M) (dom_mem hp₂M) hp₁Fin hp₂Fin⟩
  exact ⟨p₁ ∪ p₂, hU,
    (cohenPoset_le_iff hκM).mpr ⟨hU, hp₁, fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩,
    (cohenPoset_le_iff hκM).mpr ⟨hU, hp₂, fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩⟩

/-- For every sequence of `ω₁` Cohen conditions there are an uncountable set `W` of indices, a
finite set `r` and a function `c` such that the domains of the conditions with index in `W` form a
`Δ`-system with root `r`, and `c` is the restriction to `r` of each of these conditions. -/
theorem cohenPoset_exists_delta_system {ρ : ZFSet.{u}} (hκM : κ ∈ M) (hρ : ρ ∈ M)
    (hρf : ZFSet.IsFunc (aleph1In M) (cohenPoset M κ hκM).P ρ) :
    ∃ W ∈ M, W ⊆ aleph1In M ∧ ¬ IsCountableIn M W ∧ ∃ r ∈ M, IsFiniteIn M r ∧
      (∀ ξ ∈ W, ∀ η ∈ W, ξ ≠ η → dom (apply ρ ξ) ∩ dom (apply ρ η) = r) ∧
      ∃ c ∈ M, ∀ ξ ∈ W, restrict (apply ρ ξ) r = c := by
  have hO := aleph1In_mem (M := M)
  have hκω := prod_mem hκM omega_mem
  have h2 := zfNat_mem (M := M) 2
  have hP {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) :=
    (mem_cohenPoset_P hκM).mp (apply_mem_codomain hρf hξ)
  obtain ⟨D, hD, hDf, hDs⟩ := exists_selector_of_definable hO (finSubsetsIn_mem hκω)
    (P := fun ξ d ↦ d = dom (apply ρ ξ)) (by zfdef) fun ξ hξ ↦ by
      obtain ⟨hp, hps, -, hpd⟩ := hP hξ
      refine ⟨_, (mem_finSubsetsIn hκω).mpr ⟨dom_mem hp, fun x hx ↦ ?_, hpd⟩, rfl⟩
      obtain ⟨y, h⟩ := mem_dom.mp hx
      exact (ZFSet.pair_mem_prod.mp (hps h)).1
  obtain ⟨W, hW, hWO, hWc, r, hr, hrf, -, hWr⟩ :=
    exists_uncountable_delta_subset hO hκω hD not_isCountableIn_aleph1In hDf
  -- there are only countably many functions from `r` to `2`
  have hr2 := prod_mem hr h2
  obtain ⟨c, hc, hu⟩ := exists_uncountable_fibre (R := fun c ξ ↦ c = restrict (apply ρ ξ) r)
    hW (finSubsetsIn_mem hr2) hWc (isCountableIn_finSubsetsIn hr2 (isCountableIn_prod hr h2
      (isCountableIn_of_isFiniteIn hr hrf) (isCountableIn_zfNat 2))) (by zfdef) fun ξ hξ ↦ by
      obtain ⟨hp, hps, hpf, hpd⟩ := hP (hWO hξ)
      have hq := restrict_mem hp hr
      refine ⟨_, (mem_finSubsetsIn hr2).mpr ⟨hq, fun z hz ↦ ?_, isFiniteIn_of_subset hq hp
        (fun z hz ↦ (mem_restrict.mp hz).1) (isFiniteIn_of_isFunction_dom_finite hp hpf hpd)⟩, rfl⟩
      obtain ⟨hz, x, hx, y, rfl⟩ := mem_restrict.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hps hz)).2⟩
  have hcM := trans (finSubsetsIn_mem hr2) hc
  refine ⟨_, sep_mem_of_definable (by zfdef) hW, fun ξ hξ ↦ hWO (ZFSet.mem_sep.mp hξ).1, hu, r, hr,
    hrf, fun ξ hξ η hη hne ↦ ?_, c, hcM, fun ξ hξ ↦ (ZFSet.mem_sep.mp hξ).2.symm⟩
  have hξ := (ZFSet.mem_sep.mp hξ).1
  have hη := (ZFSet.mem_sep.mp hη).1
  rw [← hWr ξ hξ η hη hne, hDs ξ (hWO hξ), hDs η (hWO hη)]

/-- Every sequence of `ω₁` Cohen conditions has an uncountable subsequence of pairwise compatible
conditions. -/
theorem cohenPoset_precaliber_aleph1 {ρ : ZFSet.{u}} (hκM : κ ∈ M) (hρ : ρ ∈ M)
    (hρf : ZFSet.IsFunc (aleph1In M) (cohenPoset M κ hκM).P ρ) :
    ∃ U ∈ M, U ⊆ aleph1In M ∧ ¬ IsCountableIn M U ∧
      ∀ α ∈ U, ∀ β ∈ U, (cohenPoset M κ hκM).Compat (apply ρ α) (apply ρ β) := by
  obtain ⟨W, hW, hWO, hWc, r, -, -, hWr, c, -, hc⟩ := cohenPoset_exists_delta_system hκM hρ hρf
  refine ⟨W, hW, hWO, hWc, fun ξ hξ η hη ↦ ?_⟩
  have hP {ξ : ZFSet.{u}} (hξ : ξ ∈ W) := apply_mem_codomain hρf (hWO hξ)
  have hf := ((mem_cohenPoset_P hκM).mp (hP hξ)).2.2.1
  by_cases he : ξ = η
  · exact he ▸ .refl (hP hξ)
  refine cohenPoset_union_compat hκM (hP hξ) (hP hη) fun x y₁ y₂ h₁ h₂ ↦ ?_
  have hx : x ∈ r := hWr ξ hξ η hη he ▸
    ZFSet.mem_inter.mpr ⟨mem_dom.mpr ⟨y₁, h₁⟩, mem_dom.mpr ⟨y₂, h₂⟩⟩
  have h₂' := pair_mem_restrict.mpr ⟨h₂, hx⟩
  rw [hc η hη, ← hc ξ hξ] at h₂'
  exact hf.2 x y₁ y₂ h₁ (pair_mem_restrict.mp h₂').1

/-- Cohen forcing has property (K). -/
theorem cohenPoset_hasPropertyK (hκM : κ ∈ M) : HasPropertyKIn M (cohenPoset M κ hκM) :=
  fun _ hρ hρf ↦ cohenPoset_precaliber_aleph1 hκM hρ hρf

/-- Cohen forcing has the countable chain condition. -/
theorem cohenPoset_hasCCC (hκM : κ ∈ M) : HasCCC M (cohenPoset M κ hκM) :=
  (cohenPoset_hasPropertyK hκM).hasCCC

end TopologyByExample.Forcing
