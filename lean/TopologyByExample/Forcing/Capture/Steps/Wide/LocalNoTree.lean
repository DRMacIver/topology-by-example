/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.CalendarNoTree
public import TopologyByExample.Forcing.Capture.Steps.Wide.LocalRules

/-!
# The local resolution rule implies the Souslin hypothesis

To verify the calendar condition it suffices to check the resolution
of each accepted row over its own restricted preparation. The local
rules provide the full inductive conclusions about the preceding
iteration when checking this additional property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureTraces CaptureIteration CaptureBranch

variable {M : CTM.{u}} {G H : Set ZFSet.{u}} {B T Z X d f τ : ZFSet.{u}}
  {α : Requirement.{u}}

/-- It is enough to discharge marked requests under the same local
hypotheses as those used to verify each nonzero row. -/
theorem LocalRules.no_tree
    (r : LocalRules (aleph2In_mem (M := M.carrier)) isOrdinal_aleph2In α B Z X)
    (hb : B ∈ M.carrier) (hx : X ∈ M.carrier) (hf : Full M.carrier X)
    (hl : Localizes M.carrier M.carrier X) (h : GroundCalendar M.carrier T true d)
    (hCH : CHIn M.carrier) (ht : τ ∈ T) (hs : slots (aleph1In M.carrier) ⊆ T)
    (hr : ∀ i, ∀ hi : i ∈ aleph2In M.carrier, ∅ ∈ i →
      ∀ G, ∀ hg : IsGeneric (prep (trans aleph2In_mem hi) true) G, ∀ f,
      ∀ s : LocalizedSequence hg (isOrdinal_aleph2In.mem hi) α B Z X f,
      ∀ y ∈ (M.extend _ hg).carrier, y ⊆ B →
        let g := genericSet (prep (trans aleph2In_mem hi) true) G
        α.test (M.extend _ hg).carrier y Z f g →
          Discharges s.iter.poset i y (slot s.iter.poset T d i g) τ)
    {hg : IsGeneric (prep (aleph2In_mem (M := M.carrier)) true) G}
    (s : LocalizedSequence hg isOrdinal_aleph2In α B Z X f) (hh : IsGeneric s.iter.poset H) :
    ¬ ExistsBinarySouslinTreeIn ((M.extend _ hg).extend _ hh).carrier := by
  refine h.no_tree hCH ht hs hg s.iter s.toPreparedSequence.earlierRows
    s.localizing.here.ccc ?_ hh
  intro i hi h₀ _ _ _ K
  have p := r.localize hb hx hf hl (s.iter.ord.isTransitive _ hi)
    (s.toPreparedSequence.stage hb hi)
  obtain ⟨hy, he⟩ := (s.earlier i hi).2
  have hB : B ∈ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem hb
  have hsub := ((mem_powersetIn hB).mp (apply_mem_codomain s.fn hi)).2
  exact @hr _ hi h₀ _ _ _ p _ hy hsub he

end TopologyByExample.Forcing.CaptureWide
