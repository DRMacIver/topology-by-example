/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.PPoint.LimitStep
import TopologyByExample.Forcing.Iteration.LabelledFusion.Sequence

/-!
# The internal sequence of master conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
The application of the shared fusion theorem was written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N k₀ w : ZFSet.{u}}

open Setup

/-- The condition built from the increasing sequence of prefixes and
the accompanying sequence of label relations. -/
structure Fusion (H : Setup S hβ U D k₀ p B θ N w) (r : ZFSet.{u})
    (q F : ℕ → ZFSet.{u}) : Prop where
  mem : r ∈ (P S hβ).P
  res : ∀ i, restrict r (stage w i) = q i
  initial : (P S (H.index 0)).Le (q 0) (restrict p (stage w 0))
  internal : ∀ i, F i ∈ M.carrier
  valid : ∀ i, Valid (P S hβ) D B N p (stage w i) (zfNat i) (q i) (F i)
  step : ∀ i, Progress (P S hβ) (stage w i) (stage w (i + 1)) (q i) (F i) (q (i + 1)) (F (i + 1))

namespace Setup

variable (H : Setup S hβ U D k₀ p B θ N w)

include H

/-- The union of the internally selected prefixes is a condition. -/
theorem fusion : ∃ r q F, Fusion H r q F := by
  obtain ⟨x, -, y, hy, hgen, hstart, hv⟩ := H.initial_state
  have hd := def_advance S hβ H.colour.table.mem (H.point.mem_model H.diagonal.mem)
    H.model.elem.1 (H.model.trans H.start) H.mem
  have W : RandomGuess.StageSequence S hβ θ N w := ⟨H.model, H.mem, H.func, H.inc, H.cof⟩
  obtain ⟨r, q, F, L, rfl, -, -, -⟩ :=
    W.labelled_fusion (R := Advance S hβ D B N p w) (fun _ _ _ ↦ True) (fun _ _ ↦ True)
      hy hgen trivial hv hd (fun i {_ _} hq _ ↦ H.step i hq) fun i {_ _ _ _} h ↦ by
        obtain ⟨he, hq, hv, hp⟩ := H.unpack i h
        exact ⟨he, hq, trivial, hv, hp, trivial⟩
  exact ⟨r, q, F, L.mem, L.res, hstart, L.internal, L.valid, L.step⟩

end Setup

end TopologyByExample.Forcing.PPointLimit
