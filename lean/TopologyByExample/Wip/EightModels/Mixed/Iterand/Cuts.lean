/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Iterand.Stage
public import TopologyByExample.Wip.EightModels.Mixed.System.Guides

/-!
# The mixed iteration of the posets of targets

The threads of the mixed iteration are formed at the limit cuts above `b` with a countable cofinal
subset. These cuts form a set of the model. At a limit cut above `b` outside this set, every
countable subset is bounded. With this set of cuts and the posets of targets for the tails of the
patterns as iterands, an iteration with guides has a mixed iteration.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel

section Cuts

variable (V : Set ZFSet.{u}) [TransitiveModel V] (κ b : ZFSet.{u})

/-- The set `C` is a countable cofinal subset of `ξ`. -/
def IsCofinalIn (ξ C : ZFSet.{u}) : Prop := C ⊆ ξ ∧ IsCountableIn V C ∧ ∀ η ∈ ξ, ∃ θ ∈ C, η ∈ θ

/-- The limit cuts above `b` with a countable cofinal subset. -/
def threadCuts : ZFSet.{u} :=
  ZFSet.sep (fun ξ ↦ b ∈ ξ ∧ (∀ η ∈ ξ, insert η η ∈ ξ) ∧ ∃ C ∈ V, IsCofinalIn V ξ C) κ

variable {V κ b} {C ξ : ZFSet.{u}}

omit [TransitiveModel V] in
/-- The defining property of `threadCuts`. -/
theorem mem_threadCuts : ξ ∈ threadCuts V κ b ↔
    ξ ∈ κ ∧ b ∈ ξ ∧ (∀ η ∈ ξ, insert η η ∈ ξ) ∧ ∃ C ∈ V, IsCofinalIn V ξ C := ZFSet.mem_sep

/-- The set of cuts at which threads are formed is in the model. -/
theorem threadCuts_mem (hκ : κ ∈ V) (hb : b ∈ V) : threadCuts V κ b ∈ V :=
  sep_mem_of_definable (by unfold IsCofinalIn; zfdef [definable1_isCountableIn]) hκ

omit [TransitiveModel V] in
/-- At the other limit cuts, countable subsets are bounded. -/
theorem exists_bound_of_countable (hκ : ZFSet.IsOrdinal κ) (hξ : ξ ∈ κ) (hbξ : b ∈ ξ)
    (hl : ∀ η ∈ ξ, insert η η ∈ ξ) (h : ξ ∉ threadCuts V κ b) (hC : C ∈ V) (hCξ : C ⊆ ξ)
    (hc : IsCountableIn V C) : ∃ η ∈ ξ, ∀ θ ∈ C, θ ⊆ η := by
  by_contra hne
  refine h (mem_threadCuts.mpr ⟨hξ, hbξ, hl, C, hC, hCξ, hc, fun η hη ↦ ?_⟩)
  by_contra hn
  refine hne ⟨η, hη, fun θ hθ ↦ ?_⟩
  have hξo := hκ.mem hξ
  rcases ZFSet.IsOrdinal.mem_trichotomous (hξo.mem (hCξ hθ)) (hξo.mem hη) with h | h | h
  · exact (hξo.mem hη).isTransitive _ h
  · exact h ▸ fun _ ↦ id
  · exact (hn ⟨θ, hθ, h⟩).elim

end Cuts

/-- The frame of the mixed iteration of the posets of targets along an iteration with guides. -/
def targetFrame {M : CTM.{u}} {D : GuideData M.carrier} (hD : D.IsIteration)
    {Q : ForcingPoset M.carrier} (hQ : D.IsStage D.κ Q) (hQ1 : Q.one = ∅) (h0 : ∅ ∈ D.T)
    {b : ZFSet.{u}} (hb : b ∈ D.κ) (hDb : D.b ⊆ b) : Frame M :=
  frameOfGuides hD hQ hQ1 (targetSpec M D.κ_mem D.κ_ord D.patterns.mem h0)
    (targetSpec_one_def M D.κ_mem D.κ_ord D.patterns.mem h0) hb hDb
    (threadCuts_mem D.κ_mem (trans D.κ_mem hb)) fun _ hξ ↦
      ⟨(mem_threadCuts.mp hξ).2.1, (mem_threadCuts.mp hξ).2.2.1⟩

/-- **The mixed iteration of the posets of targets exists.** -/
theorem exists_isSystem_targetFrame {M : CTM.{u}} {D : GuideData M.carrier} (hD : D.IsIteration)
    {Q : ForcingPoset M.carrier} (hQ : D.IsStage D.κ Q) (hQ1 : Q.one = ∅) (h0 : ∅ ∈ D.T)
    {b : ZFSet.{u}} (hb : b ∈ D.κ) (hDb : D.b ⊆ b) :
    ∃ C, (targetFrame hD hQ hQ1 h0 hb hDb).IsSystem C := Frame.exists_isSystem _

end TopologyByExample.Forcing.EightModels.Mixed
