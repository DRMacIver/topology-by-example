/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.GenericBook
public import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred
public import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.LeftSeparated.Limits
import TopologyByExample.Forcing.MixedIteration.Rule
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The limit stages of the iteration

The limit stages, including zero, form a set in the model. They occur
cofinally often below the second uncountable cardinal.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel IndependentSplitting

/-- The ordinals below `ω₂` which are not successors. -/
@[expose] noncomputable def limitStages (N : Set ZFSet.{u}) [TransitiveModel N] : ZFSet.{u} :=
  ZFSet.sep (fun α ↦ ¬ ∃ γ ∈ α, α = insert γ γ) (aleph2In N)

section

variable {N : Set ZFSet.{u}} [TransitiveModel N]

theorem limitStages_mem : limitStages N ∈ N :=
  sep_mem_of_definable (by zfdef) aleph2In_mem

theorem limitStages_subset : limitStages N ⊆ aleph2In N := ZFSet.sep_subset

theorem exists_eq_of_notMem_limitStages {α : ZFSet.{u}} (hα : α ∈ aleph2In N)
    (h : α ∉ limitStages N) : ∃ γ ∈ α, α = insert γ γ := by
  by_contra h'
  exact h (ZFSet.mem_sep.mpr ⟨hα, h'⟩)

theorem insert_notMem_limitStages (γ : ZFSet.{u}) : insert γ γ ∉ limitStages N :=
  fun h ↦ (ZFSet.mem_sep.mp h).2 ⟨γ, ZFSet.mem_insert _ _, rfl⟩

/-- Before each successor there is a last ordinal which is not a successor. -/
theorem exists_prev {δ : ZFSet.{u}} (hδ : δ ∈ aleph2In N) (h : δ ∉ limitStages N) :
    ∃ θ ∈ limitStages N, θ ∈ δ ∧ ∀ ζ ∈ limitStages N, ζ ∈ δ → ζ ∈ θ ∨ ζ = θ := by
  induction δ using ZFSet.inductionOn with
  | _ δ ih =>
  obtain ⟨γ, hγ, rfl⟩ := exists_eq_of_notMem_limitStages hδ h
  by_cases hT : γ ∈ limitStages N
  · exact ⟨γ, hT, hγ, fun ζ _ hζ ↦ (ZFSet.mem_insert_iff.mp hζ).symm⟩
  obtain ⟨θ, hθ, hθγ, h'⟩ := ih γ hγ (isOrdinal_aleph2In.isTransitive _ hδ hγ) hT
  refine ⟨θ, hθ, ZFSet.mem_insert_of_mem _ hθγ, fun ζ hζ hζγ ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hζγ with rfl | hζγ
  exacts [(hT hζ).elim, h' ζ hζ hζγ]

/-- Above every ordinal below `ω₂` there is one which is not a successor. -/
theorem exists_limitStage_above {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In N) : ∃ α ∈ limitStages N, β ∈ α := by
  obtain ⟨α, hα, h⟩ := exists_limitOrd_above hβ
  have h' := mem_limitOrdsOmega2.mp hα
  refine ⟨α, ZFSet.mem_sep.mpr ⟨h'.1, fun ⟨γ, hγ, he⟩ ↦ ?_⟩, h⟩
  have h1 := h'.2.2.2 γ hγ
  rw [he] at h1
  exact ZFSet.mem_irrefl _ h1

end

end TopologyByExample.Forcing.MixedTower
