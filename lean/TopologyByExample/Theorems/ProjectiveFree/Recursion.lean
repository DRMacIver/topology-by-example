/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.WellFounded

/-!
# Well-founded recursion with a local correctness condition

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

Codex (OpenAI's AI model), working under the direction of David R. MacIver,
extracted and reorganized this argument for the main library.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.LadderSystem

/-- Recursion along a well-order with a condition relating each value to the earlier ones. -/
theorem exists_rec {ι D : Type} [LinearOrder ι] [WellFoundedLT ι] [Nonempty D]
    (G : (ι → D) → ι → D → Prop)
    (congr : ∀ f f' α d, (∀ β < α, f β = f' β) → G f α d → G f' α d)
    (step : ∀ f α, (∀ β < α, G f β (f β)) → ∃ d, G f α d) :
    ∃ f : ι → D, ∀ α, G f α (f α) := by
  classical
  let ext : ∀ α, (∀ β, β < α → D) → ι → D := fun α ih β ↦
    if h : β < α then ih β h else Classical.arbitrary D
  let F : ∀ α, (∀ β, β < α → D) → D := fun α ih ↦ Classical.epsilon fun d ↦ G (ext α ih) α d
  let f : ι → D := (wellFounded_lt (α := ι)).fix F
  have hf : ∀ α, f α = F α fun β _ ↦ f β := fun α ↦ WellFounded.fix_eq _ _ _
  have he : ∀ α β, β < α → ext α (fun β _ ↦ f β) β = f β := fun α β h ↦ dite_eq_left h
  refine ⟨f, fun α ↦ ?_⟩
  induction α using (wellFounded_lt (α := ι)).induction with
  | h α ih =>
    obtain ⟨d, hd⟩ := step f α ih
    have h1 : G (ext α fun β _ ↦ f β) α d := congr _ _ _ _ (fun β h ↦ (he α β h).symm) hd
    have h2 := Classical.epsilon_spec (p := fun d ↦ G (ext α fun β _ ↦ f β) α d) ⟨d, h1⟩
    rw [hf α]
    exact congr _ _ _ _ (fun β h ↦ he α β h) h2

end TopologyByExample.OpenProblems.Resolved.LadderSystem
