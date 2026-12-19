/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionMissingTips
public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Spaces.Sphere
import Mathlib.Topology.Separation.Connected

/-!
# Cozero complements with countably many arms

An open set omitting the centre is a countable union of cozero sets,
one pulled back by each retraction onto an arm and one pulled back
from the sphere. Removing the centre from the exterior of a given
cozero set therefore yields a cozero complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.IndependentProjection.Missing

open WedgeAt Fan Fan.Space

variable {ι X : Type} {o d : X} {s : Tag.S} [TopologicalSpace X]
  [PerfectlyNormalSpace X] [Countable ι]

local notation "W" => WithSphere ι o d s

private theorem punctured_cozero {V : Set W} (hv : IsOpen V) (hh : inr hub ∉ V) :
    IsCozero V := by
  let B := (retractLeft : W → Tag.S) ⁻¹' (inl ⁻¹' V)
  let C (i : ι) : Set W := (retract i ∘ retractRight) ⁻¹' ((inr ∘ arm i) ⁻¹' V)
  have hb : IsCozero B := by
    apply IsCozero.preimage _ continuous_retractLeft
    exact isZeroSet_of_closed_perfectlyNormal
      (hv.preimage WedgeAt.continuous_inl).isClosed_compl
  have hc (i : ι) : IsCozero (C i) := by
    apply IsCozero.preimage _ ((continuous_retract le_rfl i).comp continuous_retractRight)
    exact isZeroSet_of_closed_perfectlyNormal
      (hv.preimage (WedgeAt.continuous_inr.comp (continuous_arm i))).isClosed_compl
  have he : V = ⋃₀ insert B (range C) := by
    rw [sUnion_insert, sUnion_range]
    ext z
    have hg : glue ∉ V := by simpa using hh
    rcases Tag.parts z with ⟨b, rfl⟩ | ⟨a, rfl⟩
    · constructor
      · intro h
        exact .inl (by simpa [B] using h)
      rintro (h | h)
      · simpa [B] using h
      obtain ⟨i, hi⟩ := mem_iUnion.mp h
      simp [C, retract, hg] at hi
    cases a with
    | hub =>
      simp only [mem_union, mem_iUnion, B, C, mem_preimage, Function.comp_apply,
        retractLeft_inr, retractRight_inr]
      simp [retract, hg]
    | pt j y =>
      rw [← arm_ne j y.prop]
      constructor
      · intro h
        exact .inr (mem_iUnion.mpr ⟨j, by simpa [C] using h⟩)
      rintro (h | h)
      · simp [B, hg] at h
      obtain ⟨i, hi⟩ := mem_iUnion.mp h
      by_cases he : i = j
      · subst i
        simpa [C] using hi
      simp [C, retract_other he, hg] at hi
  rw [he]
  apply isCozero_sUnion ((countable_range C).insert B)
  rintro _ (rfl | ⟨i, rfl⟩)
  · exact hb
  exact hc i

theorem cozero [ConnectedSpace W] [Nontrivial W] [T1Space W] : CozeroComplementedSpace W := by
  constructor
  intro U _
  let a : W := inr hub
  let V := (closure U)ᶜ \ {a}
  have hv : IsOpen V := isClosed_closure.isOpen_compl.sdiff isClosed_singleton
  refine ⟨V, punctured_cozero hv (fun h ↦ h.2 rfl),
    disjoint_left.mpr (fun _ hu hw ↦ hw.1 (subset_closure hu)), fun x ↦ ?_⟩
  have hs : {a}ᶜ ⊆ closure (U ∪ V) := by
    intro z hz
    rw [closure_union]
    by_cases h : z ∈ closure U
    · exact .inl h
    exact .inr (subset_closure ⟨h, hz⟩)
  exact closure_minimal hs isClosed_closure (dense_compl_singleton a x)

end TopologyByExample.IndependentProjection.Missing
