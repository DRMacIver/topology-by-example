/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IndependentSplitting.StageBook
public import TopologyByExample.Forcing.LongMixedTower.WideNames
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Iteration.Listing

/-!
# Reserving limit stages of the wide iteration

At a limit stage, including zero, use a constant name for a prescribed ground-model
order. At each successor use the proposal at its predecessor in a cofinal listing of
all small names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FSFrame

open TransitiveModel IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R : ZFSet.{u}}

/-- The constant name for a ground-model relation on `ω₁` is a small name. -/
theorem exists_constant_smallName (hR : R ∈ N) (hs : R ⊆ ZFSet.prod (aleph1In N) (aleph1In N)) :
    ∃ F ∈ smallNames N, ∀ g, ∅ ∈ g → (wide N).eval F g = R := by
  let I := wide N
  have hP := I.conds_mem I.L_mem
  have hC := cntSubsetsIn_mem hP
  have hW := prod_mem I.W_mem I.W_mem
  have h0 := empty_mem N
  have h1 := singleton_mem h0
  obtain ⟨F, hF, hf, h⟩ := exists_selector_of_definable hW hC
    (P := fun z v ↦ (z ∈ R → v = {∅}) ∧ (z ∉ R → v = ∅)) (by tvdef) fun z _ ↦ by
      by_cases hz : z ∈ R
      · exact ⟨{∅}, (mem_cntSubsetsIn hP).mpr ⟨h1, fun _ hx ↦ ZFSet.mem_singleton.mp hx ▸
          I.empty_mem_conds I.L_mem, isCountableIn_singleton h0⟩,
          fun _ ↦ rfl, fun hn ↦ (hn hz).elim⟩
      exact ⟨∅, (mem_cntSubsetsIn hP).mpr ⟨h0, ZFSet.empty_subset _,
        isCountableIn_of_isFiniteIn h0 isFiniteIn_empty⟩, fun he ↦ (hz he).elim, fun _ ↦ rfl⟩
  refine ⟨F, ZFSet.mem_sep.mpr ⟨(mem_funsIn hW hC).mpr ⟨hF, hf⟩, fun z hz hn ↦ ?_⟩,
    fun g hg ↦ ?_⟩
  · rw [← (h _ hz).2 (fun h' ↦ hn (hs h'))]
    exact pair_apply_mem_of_isFunc hf hz
  · ext z
    rw [eval, mem_nameValue]
    constructor
    · rintro ⟨hz, p, hp, -⟩
      by_contra hn
      rw [(h _ hz).2 hn] at hp
      exact ZFSet.notMem_empty _ hp
    · intro hz
      have hz' : z ∈ ZFSet.prod I.W I.W := by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
        have h1 : aleph1In N ⊆ I.W := isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
        exact ZFSet.pair_mem_prod.mpr ⟨h1 ha, h1 hb⟩
      exact ⟨hz', ∅, by rw [(h _ hz').1 hz]; exact ZFSet.mem_singleton.mpr rfl, hg⟩

/-- Small names have values supported on the smaller set of labels. -/
theorem smallName_subset {F g : ZFSet.{u}} (hF : F ∈ smallNames N) :
    (wide N).eval F g ⊆ ZFSet.prod (aleph1In N) (aleph1In N) := by
  obtain ⟨hF, h⟩ := ZFSet.mem_sep.mp hF
  intro z hz
  obtain ⟨hz, p, hp, -⟩ := mem_nameValue.mp hz
  by_contra hn
  rw [apply_eq_of_mem (isFunction_of_isFunc ((wide N).isFunc_of_mem_names hF)) (h z hz hn)] at hp
  exact ZFSet.notMem_empty _ hp

/-- A cofinal listing that uses the given name at every limit, including zero. -/
theorem exists_reserved_listing (hpow : HasInjectionIn N
    (powersetIn N (aleph1In N)) (aleph2In N)) {F : ZFSet.{u}} (hF : F ∈ smallNames N) :
    ∃ raw ∈ N, ZFSet.IsFunc (aleph2In N) (smallNames N) raw ∧
      (∀ α ∈ aleph2In N, IsLim α → apply raw α = F) ∧
      ∀ y ∈ smallNames N, ∀ β ∈ aleph2In N, ∃ α ∈ aleph2In N, β ∈ α ∧ apply raw α = y := by
  obtain ⟨f, hf, hff, hcof⟩ := exists_cofinal_listing smallNames_mem hF
    (hasInjectionIn_smallNames hpow)
  have hlim := definable_isLim (N := N)
  have hFN := trans smallNames_mem hF
  obtain ⟨raw, hr, hrf, h⟩ := exists_selector_of_definable (aleph2In_mem (M := N)) smallNames_mem
    (P := fun α y ↦ IsLim α ∧ y = F ∨ ∃ β ∈ α, α = insert β β ∧ ZFSet.pair β y ∈ f)
    (by tvdef [hlim]) fun α hα ↦ by
      rcases isLim_or_succ (isOrdinal_aleph2In.mem hα) with hl | ⟨β, hb, rfl⟩
      · exact ⟨F, hF, .inl ⟨hl, rfl⟩⟩
      have hβ := isOrdinal_aleph2In.isTransitive _ hα hb
      exact ⟨_, apply_mem_codomain hff hβ, .inr ⟨β, hb, rfl, pair_apply_mem_of_isFunc hff hβ⟩⟩
  refine ⟨raw, hr, hrf, fun α hα hl ↦ ?_, fun y hy β hβ ↦ ?_⟩
  · rcases h α hα with ⟨-, h⟩ | ⟨b, -, rfl, -⟩
    · exact h
    exact (not_isLim_succ hl).elim
  · obtain ⟨b, hb, hβb, rfl⟩ := hcof y hy β hβ
    refine ⟨_, succ_mem_aleph2In hb, ZFSet.mem_insert_of_mem _ hβb, ?_⟩
    rcases h _ (succ_mem_aleph2In hb) with ⟨hl, -⟩ | ⟨a, -, he, hp⟩
    · exact (not_isLim_succ hl).elim
    obtain rfl := eq_of_insert_self_eq he
    exact (apply_eq_of_mem (isFunction_of_isFunc hff) hp).symm

end TopologyByExample.Forcing.FSFrame
