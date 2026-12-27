/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.Models
public import TopologyByExample.Forcing.Capture.Iteration.Wide.PairModel

/-!
# A suffix of the pattern order

Over the earlier preparation the full preparation followed by forcing
with a suffix of the patterns is just the closed marked order on the
remaining coordinates. This preserves all earlier ccc posets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {G H H' : Set ZFSet.{u}}
variable {D E F X Y B a b c s t r p q j i f : ZFSet.{u}}

open CaptureStart
variable {N W : CTM.{u}}

/-- Countable data are preserved over any intermediate extension. -/
theorem fixed_middle (h : ClosedOver M N) (h' : ClosedOver M W) (hNW : N.carrier ⊆ W.carrier) :
    FixedCounts N.carrier W.carrier := by
  refine ⟨hNW, fun A hA X hX hs hc ↦ old_of_old_ordinals hNW hA hX hs hc ?_⟩
  intro α hα ho x hx hs hc
  have ha : α ∈ M.carrier := by
    obtain ⟨P, -, _, hG, rfl⟩ := h
    exact (isOrdinal_mem_genericExtension_iff hG ho).mp hα
  exact h.fixed.sub (h'.fixed.old α ha x hx hs hc)

namespace Division

variable (d : Division M.carrier D E F) (hG : IsGeneric (prep d.whole true) G)
include d hG

/-- The earlier preparation on the second side has the same anchors as the
corresponding quotient presentation. -/
theorem anchors_eq : anchors (d.snd hG) = anchors (d.quotient hG) := by
  ext s
  rw [mem_anchors, mem_anchors]

/-- The pattern order on the second side has exactly the conditions of the
full pattern order for the quotient. -/
theorem suffix_eq (hF : F ∈ (M.extend _ hG).carrier) :
    ((generic_system hG).poset hF).P = (threads (d.quotient hG)).P := by
  rw [threads_P, ← d.anchors_eq hG]
  ext s
  rw [System.mem_poset, patterns_eq_anchors hG, mem_anchors_project hG d.right d.sub_right]
  refine and_congr_right fun hs ↦ ⟨fun h ↦ ?_, dom_sub d.right⟩
  obtain ⟨hm, hp, hf, hc⟩ := (mem_assignments d.whole).mp (anchors_sub hG hs)
  refine (mem_assignments d.right).mpr ⟨hm, ?_, hf, hc⟩
  intro z hz
  obtain ⟨i, -, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hp hz)
  exact ZFSet.pair_mem_prod.mpr ⟨h (mem_dom.mpr ⟨_, hz⟩), hx⟩

/-- Adjoining a generic for the suffix gives a closed extension of the
earlier preparation. -/
theorem suffix_over {hF : F ∈ (M.extend _ hG).carrier}
    (hH : IsGeneric ((generic_system hG).poset hF) H) :
    ClosedOver (d.earlier hG) ((M.extend _ hG).extend _ hH) := by
  have hl : ((generic_system hG).poset hF).le = (threads (d.quotient hG)).le := by
    change ZFSet.pairSep (fun x y ↦ y ⊆ x) ((generic_system hG).poset hF).P
      ((generic_system hG).poset hF).P = ZFSet.pairSep (fun x y ↦ y ⊆ x)
        (threads (d.quotient hG)).P (threads (d.quotient hG)).P
    rw [d.suffix_eq hG hF]
  obtain ⟨h, he⟩ := transfer (congrArg CTM.carrier (d.extension hG))
    (d.suffix_eq hG hF) hl rfl hH
  exact ⟨_, distinguished_closed _, _, paired_generic (d.quotient hG) h,
    he.trans (CTM.eq_of_carrier_eq (paired_extension (d.quotient hG) h))⟩

/-- Forcing with a suffix adds no countable subsets of old sets. -/
theorem suffix_noNew (hF : F ∈ (M.extend _ hG).carrier) :
    NoNewReals.NoNew (M := M.extend _ hG) ((generic_system hG).poset hF) := by
  intro H hH
  exact (fixed_middle (d.over hG) (d.suffix_over hG hH)
    (subset_genericExtension _ hH.one_mem)).old

end Division

end TopologyByExample.Forcing.CaptureWide
