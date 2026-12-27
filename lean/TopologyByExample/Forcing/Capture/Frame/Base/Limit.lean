/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Chains
public import TopologyByExample.Forcing.Capture.Frame.Base.Pack

/-!
# Countable limits of schemes

Pack the earlier schemes into one test. Each of its rows is a
consequence of a request on the chain, and every earlier request
occurs as one of its rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture.Trace.Chain

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B C Y : ZFSet.{u}}
  {P : (ZFSet.{u} → Prop) → Prop}

/-- A countable chain has a lower bound for the refinement order. -/
theorem limit (h : Algebra S B) (hs : Stored V S B) (hP : Positive S B P Y)
    (hc : Chain S B P C Y) (hC : C ∈ V) (hc' : IsCountableIn V C) :
    ∃ b ∈ B, Scheme S B P (row b) ∧ ∀ g ∈ C, Stronger S b g Y := by
  have hY := h.sub hP.letters
  obtain ⟨b, hb, hp⟩ := hs.pack h hC hc' (R := row) (by unfold row; zfdef)
    (fun _ hg ↦ binary_row h (hc.sub hg))
  refine ⟨b, hb, hc.scheme hP (binary_row h hb) ?_, fun _ hg ↦ hp.refines hY hg⟩
  intro u hu
  rcases hp.rows u hu with ha | ⟨g, hg, t, ht, he⟩
  · obtain ⟨g, hg⟩ := hc.exists_mem
    exact ⟨g, hg, ∅, h.empty, fun _ hl _ ↦ ha _ (hY hl)⟩
  exact ⟨g, hg, t, ht, fun _ hl ↦ (he _ (hY hl)).mpr⟩

end TopologyByExample.Forcing.Capture.Trace.Chain
