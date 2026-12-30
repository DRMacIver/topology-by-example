/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CompactHausdorffProperties
import all TopologyByExample.Theorems.CozeroComplements

/-!
# Completely regular countably tight F-spaces are extremally disconnected

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TightCozero

noncomputable section

variable {X : Type*} [TopologicalSpace X] [CompletelyRegularSpace X] [CountablyTightSpace X]

/-- An open set can be replaced by a cozero subset while preserving
one prescribed point of its closure. -/
theorem witness {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ closure U) :
    ∃ V ⊆ U, IsCozero V ∧ x ∈ closure V := by
  obtain ⟨D, hd, hc, hx'⟩ := CountablyTightSpace.out U x hx
  have := hc.to_subtype
  have piece (y : D) : ∃ V ⊆ U, IsCozero V ∧ y.val ∈ V := by
    obtain ⟨f, hf, h₀, h₁⟩ := CompletelyRegularSpace.completely_regular y.val _
      ho.isClosed_compl (notMem_compl_iff.mpr (hd y.property))
    let g : C(X, ℝ) := ⟨fun z ↦ (f z : ℝ) - 1,
      (continuous_subtypeVal.comp hf).sub continuous_const⟩
    refine ⟨_, ?_, cozero_ne g, by simp [g, h₀]⟩
    intro z hz
    by_contra hn
    have he : f z = 1 := h₁ hn
    exact hz (by simp [g, he])
  choose V hs hv hy using piece
  refine ⟨⋃₀ range V, sUnion_subset fun W hw ↦ ?_,
    isCozero_sUnion (countable_range V) (by rintro _ ⟨y, rfl⟩; exact hv y), closure_mono ?_ hx'⟩
  · obtain ⟨y, rfl⟩ := hw
    exact hs y
  exact fun y h ↦ mem_sUnion.mpr ⟨_, mem_range_self (⟨y, h⟩ : D), hy ⟨y, h⟩⟩

/-- Countable tightness is enough for the cozero separation in an
F-space to apply at a common closure point of arbitrary open sets. -/
theorem extremal [FSpace X] : ExtremallyDisconnected X := by
  refine ⟨fun U ho ↦ ?_⟩
  let V := (closure U)ᶜ
  have hv : IsClosed V := by
    refine isClosed_of_closure_subset fun x hx hu ↦ ?_
    obtain ⟨A, ha, ha', hxa⟩ := witness ho hu
    obtain ⟨B, hb, hb', hxb⟩ := witness (show IsOpen V from isClosed_closure.isOpen_compl) hx
    obtain ⟨f, hf⟩ := cozero_repr ha'
    obtain ⟨g, hg⟩ := cozero_repr hb'
    have he := FSpace.out f g
    rw [hf, hg] at he
    exact disjoint_left.mp (he (disjoint_left.mpr fun _ h₁ h₂ ↦
      hb h₂ (subset_closure (ha h₁)))) hxa hxb
  exact isClosed_compl_iff.mp hv

end

end TopologyByExample.TightCozero
