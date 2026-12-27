/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.Family
public import TopologyByExample.Forcing.Capture.Iteration.Guides.Filter

/-!
# Measurability and coherence of the chosen limits

One higher-level step decides all instances of a binary test. Its positive
answers form a measurable predicate. Assemble the filters into one internal
graph indexed by the levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureGuides

open TransitiveModel

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {S X B Ω π I α β γ D C U A g b z t l k : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}

open CaptureVertices

namespace Context

variable (K : Context V S X B Ω π P I)
include K

/-- A decision is positive precisely when the step requires the positive answer. -/
theorem decision_iff (hc : Complete V S B Ω π P C) (hα : α ∈ Ω)
    (hβ : β ∈ Ω) (he : α ⊆ β) (hb : b ∈ B) (hC : ZFSet.pair β b ∈ C)
    (hd : Decides S π β α g b) (hz : z ∈ S) :
    Large (filterAt V S B Ω π C α) (row g z) ↔
      Requires S b (fun l ↦ row g z (down π β α l)) := by
  refine ⟨fun h ↦ (hd z hz).resolve_right fun hn ↦ ?_,
    fun h ↦ K.large hα ⟨β, hβ, he, b, hb, hC, h⟩⟩
  exact (K.ultra hc hα).disjoint h (K.large hα ⟨β, hβ, he, b, hb, hC, hn⟩)

/-- Limits along the generated filter are measurable. -/
theorem measurable (hc : Complete V S B Ω π P C) (hα : α ∈ Ω) :
    Measurable S B (filterAt V S B Ω π C α) := by
  intro E hE
  let g := code S E
  have hg : g ∈ B := hE.test
  obtain ⟨β, hβ, he, b, hb, hC, hd⟩ := hc.decide _ hα _ hg
  obtain ⟨d, hd', hf⟩ := K.levels.code K.frame K.stored hβ hα he hg
  have h := K.frame.alg
  have hω := K.frame.naturals
  have ht : Unary S B (fun z ↦ Requires S b (row d z)) := by
    unfold Requires
    trace_def h [binary_row h hb, binary_row h hd']
  refine Read.of_iff h.toDomain ht fun ρ hρ ↦ ?_
  let U := filterAt V S B Ω π C α
  have hu := K.ultra hc hα
  have hx : Large U (row g (ρ 0)) ↔ Large U (E (ρ 0)) :=
    ⟨fun h' ↦ hu.mono h' fun _ hl ↦ (row_code h.toDomain (hρ 0) (h.nat hl)).mp,
      fun h' ↦ hu.mono h' fun _ hl ↦ (row_code h.toDomain (hρ 0) (h.nat hl)).mpr⟩
  refine Iff.trans ?_ ((K.decision_iff hc hα hβ he hb hC hd (hρ 0)).symm.trans hx)
  exact ⟨fun ⟨u, hu, hh⟩ ↦ ⟨u, hu, fun l hl h ↦ (hf _ (hρ 0) l hl).mp (hh l hl h)⟩,
    fun ⟨u, hu, hh⟩ ↦ ⟨u, hu, fun l hl h ↦ (hf _ (hρ 0) l hl).mpr (hh l hl h)⟩⟩

/-- Put all level filters into one graph. -/
theorem filter_graph (hc : Complete V S B Ω π P C) :
    ∃ D ∈ V, ZFSet.IsFunc Ω (powersetIn V (powersetIn V ZFSet.omega)) D ∧
      ∀ α ∈ Ω, apply D α = filterAt V S B Ω π C α := by
  have hω := omega_mem (M := V)
  have hR := powersetIn_mem hω
  have hΩ := K.levels.indices
  have hπ := K.levels.mem
  have hB := K.stored.tests
  have hS := K.stored.domain
  have hC := hc.mem
  let R (α U : ZFSet.{u}) := ∀ A ∈ powersetIn V ZFSet.omega, A ∈ U ↔
    Requested S B Ω π C α (fun l ↦ l ∈ A)
  have hd : Definable2 V R := by
    unfold R Requested Requires row down
    zfdef [def_app (V := V), app_mem (V := V)]
  obtain ⟨D, hD, hf, he⟩ := exists_selector_of_definable hΩ (powersetIn_mem hR) hd (by
    intro α hα
    exact ⟨_, (mem_powersetIn hR).mpr ⟨K.filter_mem hc.mem hα, (K.ultra hc hα).sub⟩,
      fun _ ha ↦ mem_filterAt.trans (and_iff_right ha)⟩)
  refine ⟨D, hD, hf, fun α hα ↦ ZFSet.ext fun A ↦ ?_⟩
  have ha := ((mem_powersetIn hR).mp (apply_mem_codomain hf hα)).2
  exact ⟨fun h ↦ mem_filterAt.mpr ⟨ha h, (he _ hα _ (ha h)).mp h⟩, fun h ↦
    (he _ hα _ (mem_filterAt.mp h).1).mpr (mem_filterAt.mp h).2⟩

/-- The assembled graph is a coherent family. -/
theorem family (hc : Complete V S B Ω π P C) :
    ∃ D, Family V S B Ω π P D ∧ Contains S D C ∧
      ∀ α ∈ Ω, apply D α = filterAt V S B Ω π C α := by
  obtain ⟨D, hD, hf, he⟩ := K.filter_graph hc
  refine ⟨D, ⟨hD, hf, fun α hα ↦ ?_, fun α hα A ha ↦ ?_, fun β hβ α hα hs A ha ↦ ?_,
    fun α hα ↦ ?_⟩, fun α g hg z hz ↦ ?_, he⟩
  · rw [he _ hα]
    exact K.ultra hc hα
  · rw [he _ hα] at ha
    exact K.positive_of_req hc.cons hα (mem_filterAt.mp ha).2
  · rw [he _ hα] at ha
    rw [he _ hβ]
    exact K.pull hc hβ hα hs ha
  · rw [he _ hα]
    exact K.measurable hc hα
  rw [he _ (hc.cons.step hg).1]
  exact K.realized hc.cons hg hz

end Context

end TopologyByExample.Forcing.CaptureGuides
