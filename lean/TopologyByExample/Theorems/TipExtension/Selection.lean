/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TipExtension.Basic
public import TopologyByExample.Theorems.UltrafilterFan.Classification
import all TopologyByExample.Theorems.UltrafilterFan.Classification
import all TopologyByExample.Spaces.UltrafilterSelection

/-!
# Selecting on the charts of an ultrafilter extension

In an extension by free ultrafilter tips, the finite and singleton fan selection
rules hold exactly when every ultrafilter is a P-point, respectively a rapid P-point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting and extending an argument supplied to the project.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TipExtension

noncomputable section

variable {I : Type*} {U : I → Ultrafilter ℕ}

local notation "X" => Space U
local notation "a" => @Space.node I U
local notation "b" => @Space.tip I U


open UltrafilterSelection UltrafilterFan

/-- Strong fan tightness on the charts suffices for both global properties. -/
theorem selection (h : ∀ i, Selects (U i)) :
    ExtremallyDisconnected X ∧ FanTightness .one X := by
  refine of_charts (P := Selects) ?_ fun _ hu ↦ hu.strongFan
  rintro (n | i) hx
  · exact (hx (isolated n)).elim
  exact ⟨U i, h i, chart U i, embedding i, rfl⟩

open SetTheory

theorem extremally_disconnected : ExtremallyDisconnected X := by
  refine ⟨fun W hw ↦ op.mpr fun i hi ↦ ?_⟩
  by_cases h : b i ∈ W
  · exact mem_of_superset (op.mp hw i h) (preimage_mono subset_closure)
  by_contra hn
  have ho : IsOpen (block U (a ⁻¹' closure W)ᶜ {i}) :=
    open_block.mpr <| by simpa using Ultrafilter.compl_mem_iff_notMem.mpr hn
  obtain ⟨x, hx, he⟩ := mem_closure_iff.mp hi _ ho (tip_mem.mpr rfl)
  cases x with
  | node n => exact node_mem.mp hx (subset_closure he)
  | tip j => exact h ((show j = i from tip_mem.mp hx) ▸ he)

/-- A separate test at each tip, including repetitions. -/
theorem finite_iff (hf : ∀ i, IsFreeUltrafilter (U i)) :
    FanTightness .fin X ↔ ∀ i, IsPPointUltrafilter (U i) := by
  constructor
  · exact fun ht i ↦ (fan_iff (hf i)).mp
      (FanTightness.of_isEmbedding (embedding i).toIsEmbedding ht)
  · intro h
    refine (of_charts (P := IsPPointUltrafilter) ?_
      (fun _ hu ↦ (fan_iff hu.1).mpr hu)).2
    rintro (n | i) hx
    · exact (hx (isolated n)).elim
    exact ⟨U i, h i, chart U i, embedding i, rfl⟩

theorem singleton_iff (hf : ∀ i, IsFreeUltrafilter (U i)) :
    FanTightness .one X ↔ ∀ i, IsPPointUltrafilter (U i) ∧ Rapid (U i) := by
  constructor
  · exact fun ht i ↦ (strong_iff (hf i)).mp
      (FanTightness.of_isEmbedding (embedding i).toIsEmbedding ht)
  · exact fun h ↦ (selection fun i ↦ selects_of_rapid (h i).1 (h i).2).2

variable {F : Ultrafilter ℕ}

/-- The singleton selection rule passes to every image filter. -/
theorem selects_map (hs : Selects F) (f : ℕ → ℕ) : Selects (F.map f) := by
  intro S hS
  obtain ⟨x, hx, he⟩ := hs (fun n ↦ f ⁻¹' S n) hS
  refine ⟨f ∘ x, hx, ?_⟩
  change f ⁻¹' range (f ∘ x) ∈ F
  exact mem_of_superset he (by rintro _ ⟨i, rfl⟩; exact ⟨i, rfl⟩)

theorem free_map (hf : (F : Filter ℕ) ≤ cofinite) {f : ℕ → ℕ}
    (hi : Function.Injective f) : (F.map f : Filter ℕ) ≤ cofinite := by
  intro A ha
  exact hf (show f ⁻¹' A ∈ cofinite from
    (mem_cofinite.mpr ((mem_cofinite.mp ha).preimage hi.injOn)))

end

end TopologyByExample.TipExtension
