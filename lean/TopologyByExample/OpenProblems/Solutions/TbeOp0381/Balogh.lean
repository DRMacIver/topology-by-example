/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Instance
public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Choice
public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Models
public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Homog

/-!
# Balogh's screenable Dowker space

Balogh's space is the space of the frame on `𝔠 × ℕ` whose requests are listed along `2 ^ 𝔠`
stages and whose preferences are read off from control pairs listed along `𝔠`. It is `T₁`,
normal and screenable, and the levels `W n` form an increasing open cover such that open sets
`G n ⊇ (W n)ᶜ` always have a common point (the property used to show that the space is not
countably metacompact). The construction and the proof follow P. Nyikos's exposition of
Balogh's example (see `TopologyByExample.OpenProblems.Solutions.TbeOp0381` for sources).

## Main results

* `TopologyByExample.ScreenableDowker.exists_screenable_dowker`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.ScreenableDowker

/-- **Balogh.** There is a normal, `T₁`, screenable space with an increasing open cover `W n` such
that open sets containing the complements `(W n)ᶜ` always have a common point. -/
theorem exists_screenable_dowker :
    ∃ (X : Type) (_ : TopologicalSpace X) (W : ℕ → Set X), NormalSpace X ∧ T1Space X ∧
      OpenProblems.IsScreenable X ∧ (∀ n, IsOpen (W n)) ∧ Monotone W ∧ ⋃ n, W n = univ ∧
      ∀ G : ℕ → Set X, (∀ n, IsOpen (G n)) → (∀ n, (W n)ᶜ ⊆ G n) → (⋂ n, G n).Nonempty := by
  obtain ⟨req, ctrl, hS⟩ := exists_setting
  set F := baloghFrame req ctrl
  refine ⟨F.Space, inferInstance, fun n ↦ (W n : Set (Col × ℕ)), F.normalSpace hS.good,
    inferInstance, F.isScreenable hS.good, fun n ↦ F.isOpen_W n, ?_, ?_, ?_⟩
  · intro m n hmn x hx
    exact lt_of_lt_of_le hx hmn
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨x.2 + 1, Nat.lt_succ_self x.2⟩
  · intro G hGo hG
    obtain ⟨D⟩ := exists_choiceData hS G hGo hG
    obtain ⟨Mo⟩ := exists_models hS D
    exact nonempty_iInter_of_models hS D Mo

end TopologyByExample.ScreenableDowker
