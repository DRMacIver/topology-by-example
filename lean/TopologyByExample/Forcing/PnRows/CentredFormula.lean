/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Uniform
public import TopologyByExample.Forcing.PnRows.CentredOrder
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.FreeHechler.Presentation

/-!
# Recognising a σ-centred order in an intermediate model

The finite lower bound condition on each colour class may be tested
using the finite subsets of the underlying set in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel TreePoset

theorem uniform_centredOrder : Uniform.{u} fun V _ ρ ↦ IsCentredOrder V (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ρ 1 ⊆ ZFSet.prod (ρ 0) (ρ 0) ∧
      (∀ x ∈ ρ 0, ZFSet.pair x x ∈ ρ 1) ∧ (∀ x ∈ ρ 0, ZFSet.pair x ∅ ∈ ρ 1) ∧
      (∀ x ∈ ρ 0, ∀ y ∈ ρ 0, ∀ z ∈ ρ 0, ZFSet.pair x y ∈ ρ 1 → ZFSet.pair y z ∈ ρ 1 →
        ZFSet.pair x z ∈ ρ 1) ∧
      ∃ E ∈ V, E ⊆ ZFSet.prod (ρ 0) (ρ 0) ∧
        (∀ x ∈ ρ 0, ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ E) ∧
        ∀ n ∈ ZFSet.omega, ∀ F ∈ finSubsetsIn V (ρ 0), (∀ x ∈ F, ZFSet.pair x n ∈ E) →
          ∃ z ∈ ρ 0, ∀ x ∈ F, ZFSet.pair z x ∈ ρ 1 := by
    uform_auto [FreePoset.term_fin]
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  constructor
  · rintro ⟨hs, hr, ht, htr, E, he, hes, htot, hb⟩
    refine ⟨hs, hr, ht, fun x y z h1 h2 ↦ ?_, E, he, hes, htot, fun n hn F hf ↦ ?_⟩
    · obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp (hs h1)
      exact htr _ hx _ hy _ (ZFSet.pair_mem_prod.mp (hs h2)).2 h1 h2
    obtain ⟨A, ha, hd⟩ := exists_mem_finSubsetsIn (hρ 0) F.finite_toSet
      (fun x hx ↦ (hf x hx).1)
    obtain ⟨z, hz, hl⟩ := hb n hn A ha fun x hx ↦ (hf x ((hd x).mp hx)).2
    exact ⟨z, hz, fun x hx ↦ hl x ((hd x).mpr hx)⟩
  rintro ⟨hs, hr, ht, htr, E, he, hes, htot, hb⟩
  refine ⟨hs, hr, ht, fun x _ y _ z _ ↦ htr x y z, E, he, hes, htot, fun n hn A ha hd ↦ ?_⟩
  obtain ⟨hao, hf⟩ := (mem_finSubsetsIn_iff (hρ 0)).mp ha
  obtain ⟨z, hz, hl⟩ := hb n hn hf.toFinset fun x hx ↦
    ⟨hao (hf.mem_toFinset.mp hx), hd _ (hf.mem_toFinset.mp hx)⟩
  exact ⟨z, hz, fun x hx ↦ hl x (hf.mem_toFinset.mpr hx)⟩

end TopologyByExample.Forcing.PnRows
