/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.Step
import TopologyByExample.Forcing.Iteration.LabelledFusion.Sequence

/-!
# Assembling a hitting master at a limit stage

Initially record the requested label wherever the prefix extends its
restriction, and the empty continuation on incompatible prefixes. Fuse
along the internally chosen sequence of successive refinements.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
The application of the shared fusion theorem was written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IndexedRows

open PPointLimit PPointLimit.Setup TransitiveModel

variable {M : CTM.{u}} {J κ k β θ N E X p τ c w e r v q₀ : ZFSet.{u}}
  {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}

/-- The sequence of prefixes together with its union and labelled continuations. -/
structure Run (H : Plan J S hβ θ N w e c τ E X) (p q₀ r : ZFSet.{u}) (q F : ℕ → ZFSet.{u}) :
    Prop where
  mem : r ∈ (P S hβ).P
  res : ∀ i, restrict r (stage w i) = q i
  initial : q 0 = q₀
  first : ∀ t, (P S hβ).Le t (restrict p (stage w 0)) → ZFSet.pair t p ∈ F 0
  internal : ∀ i, F i ∈ M.carrier
  valid : ∀ i, Valid (P S hβ) ∅ ∅ N ∅ (stage w i) (zfNat i) (q i) (F i)
  step : ∀ i, Progress (P S hβ) (stage w i) (stage w (i + 1)) (q i) (F i) (q (i + 1)) (F (i + 1))
  recorded : ∀ i, Recorded J (P S hβ) E X (apply e (zfNat i)) (F (i+1))

namespace Plan

variable (H : Plan J S hβ θ N w e c τ E X)

include H

/-- Perform the fusion in the ambient model. -/
theorem run (hp : p ∈ (P S hβ).P) (hpn : p ∈ N)
    (hg : IsNGenericIn M.carrier (P S (H.index 0)) N q₀)
    (hh : Guard J (P S (H.index 0)) N E X q₀) :
    ∃ r q F, Run H p q₀ r q F := by
  obtain ⟨y, hy, hv, hfirst⟩ := LaverHitting.start H.model (H.sub 0) hg.1 hp hpn
  have hd := def_advance_hit S hβ
    (H.model.trans (H.rows _ (H.index 0) (H.mono (Nat.zero_le _))).index) H.model.elem.1
    (H.model.trans (H.rows _ (H.index 0) (H.mono (Nat.zero_le _))).mem) H.table_mem H.mem H.enum_mem
  have W : RandomGuess.StageSequence S hβ θ N w := ⟨H.model, H.mem, H.func, H.inc, H.cof⟩
  obtain ⟨r, q, F, L, hq, rfl, -, hrec⟩ :=
    W.labelled_fusion (R := AdvanceHit J S hβ N E X w e)
      (fun i q _ ↦ Guard J (P S (H.index i)) N E X q)
      (fun i ↦ Recorded J (P S hβ) E X (apply e (zfNat i)))
      hy hg hh hv hd (fun i {_ _} ↦ H.step i) (fun i {_ _ _ _} ↦ H.unpack i)
  exact ⟨r, q, F, L.mem, L.res, hq, hfirst, L.internal, L.valid, L.step, hrec⟩

end Plan

end TopologyByExample.Forcing.IndexedRows
