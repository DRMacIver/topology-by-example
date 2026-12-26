/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.Conflict

/-!
# Transfer along a sequence of cuts

An obstruction propagates along the given segments to a single
generic via fusion. It suffices to rule it out at just one cut for
each such generic. This cut may depend on the generic, and transfer
is needed only for consecutive members of the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.CutEvents

open TransitiveModel CaptureEvents CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i δ f s E T t x : ZFSet.{u}} {I : C.Iter f i} {K : C.Iter f δ}
  (R : CutEvents K T)

/-- If all earlier transfers hold, a single generic witnessing no conflict at
some cut suffices to rule out that generic as an obstruction. -/
theorem transfer (B : Mixing K) (hc : C.Sound f δ) (H : Cuts M.carrier i δ x)
    (hi : i ∈ δ) (hs : C.Pattern i s) (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : E ∈ M.carrier)
    (ha : ∀ n, ∀ hn : n ∈ ZFSet.omega, Answers (K.stage _ (H.inside n hn))
      (K.stage _ (H.inside _ (next_nat hn))))
    (hr : ∀ n, ∀ hn : n ∈ ZFSet.omega, Transfers (K.stage _ (H.inside n hn))
      (K.stage _ (H.inside _ (next_nat hn))) s (R.atCut (apply x n))
        (R.atCut (apply x (insert n n))) t)
    (stop : ∀ G, IsGeneric K.poset G → ∃ n, ∃ hn : n ∈ ZFSet.omega,
      ¬ (K.stage _ (H.inside n hn)).Seen s ((R.conflict hT hE).atCut (apply x n))
        (C.project (apply x n) G) t) :
    Transfers I K s (R.atCut i) E t := by
  intro G hg hw
  by_contra hn
  have h := K.ord.isTransitive _ hi
  have he := (R.seen_conflict hi hg hs (hc.cut h) hT ht hE).mpr ⟨hw, hn⟩
  let U := (R.conflict hT hE).thread H
  have hp : U.Propagates s t := by
    intro n hn G' hg' he'
    have hh := H.inside n hn
    exact R.conflict_step hh (H.inside _ (next_nat hn)) (H.step n hn) hg'
      (hs.tail I.mem (K.stage _ hh).mem (H.lower hn)) (hc.cut (K.ord.isTransitive _ hh))
      hT ht hE (ha _ hn) (hr _ hn) he'
  obtain ⟨q, hq, hq'⟩ := he
  have h₀ : I.Supported s ((R.conflict hT hE).atCut (apply x ∅)) q t := by
    rw [H.first]
    exact hq'
  obtain ⟨p, hp, -, -, -, hall⟩ := B.follow I h U hc hT ht hs (empty_mem _)
    (ZFSet.empty_subset _) isCountableIn_empty (hg.subset hq) h₀ hp
  obtain ⟨L, hL, hpL⟩ := exists_generic M K.poset hp
  obtain ⟨n, hn, hstop⟩ := stop L hL
  exact hstop (hall L hL hpL _ hn)

end TopologyByExample.Forcing.CaptureIteration.Plan.CutEvents
