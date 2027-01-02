/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.PointFullness

/-!
# Sequentiality of countably tight compact Hausdorff spaces

Countable tightness reduces the closedness test to closures of individual
sequences. The two principles obtained by forcing give sequential compactness
and then fullness of a family of points containing the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}
  {D : S.Part} {x : ZFSet.{u}}

/-- A point in the closure adheres to the range of some sequence in the set. -/
theorem CountablyTight.exists_sequence (ht : CountablyTight M S.carrier S.opens)
    (hx : x ∈ D.closure.val) :
    ∃ f : S.Sequence, f.range ⊆ D ∧ x ∈ f.range.closure.val := by
  obtain ⟨hx, ha⟩ := D.mem_closure_val.mp hx
  obtain ⟨C, hc, hcnt, h⟩ := ht _ D.mem_power x hx ha
  obtain ⟨hm, hs⟩ := (mem_powersetIn D.mem).mp hc
  obtain ⟨_, hy, -⟩ := h _ S.topology.univ_open hx
  obtain ⟨f, hf, hg, he⟩ := hasSurjectionIn_of_hasInjectionIn hm omega_mem hy hcnt
  let d : S.Sequence := ⟨f, hf, isFunc_mono hg (fun _ h ↦ D.subset (hs h))⟩
  refine ⟨d, fun _ h ↦ hs (ran_subset_of_isFunc hg h), d.range.mem_closure_val.mpr
    ⟨hx, h.mono ?_⟩⟩
  intro y hy
  obtain ⟨n, -, h⟩ := he y hy
  exact mem_ran.mpr ⟨n, h⟩

/-- In a countably tight space, closedness is detected by closures of sequences. -/
theorem CountablyTight.isClosed (ht : CountablyTight M S.carrier S.opens)
    (h : ∀ d : S.Sequence, d.range ⊆ D → d.range.closure ⊆ D) : D.IsClosed := by
  have he : D.closure = D := by
    refine Space.Part.ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ D.subset_closure hx⟩
    obtain ⟨d, hd, hx⟩ := ht.exists_sequence (D := D) (x := x.val) hx
    exact h d hd hx
  exact he ▸ D.isClosed_closure

/-- The fullness principle suffices once sequential compactness is known. -/
theorem CountablyTight.sequential (ht : CountablyTight M S.carrier S.opens)
    (hc : Compact M S.carrier S.opens) (hh : Hausdorff S.carrier S.opens)
    (hq : SeqCompact M S.carrier S.opens) (hp : SeqCompactPointsFullIn M) :
    Sequential M S.carrier S.opens := by
  intro A ha he
  refine ht.isClosed (D := S.part ha) fun d hd ↦ ?_
  exact d.closure_subset_seqClosed hc hh ht hq hp he hd

/-- The free-sequence and fullness principles together imply property A. -/
theorem A_of_freeSequences_of_fullness (hs : SplittingFarHasFreeSequenceIn M)
    (hp : SeqCompactPointsFullIn M) : A M := by
  refine ForSpaces.iff_forall.mpr fun S hc hh ht ↦ ?_
  exact ht.sequential (S := S) hc hh (ht.seqCompact hc hh hs) hp

end TopologyByExample.Forcing.Internal
